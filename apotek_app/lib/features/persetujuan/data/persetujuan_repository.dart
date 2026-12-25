import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../kasir/data/kasir_repository.dart';
import '../../pembelian/data/pembelian_repository.dart';
import '../../stok/data/stok_repository.dart';

/// Item antrean / riwayat persetujuan Pemilik beserta nama pemohon & pemutus.
class PersetujuanItemDetail {
  const PersetujuanItemDetail({
    required this.row,
    required this.pemohonNama,
    required this.pemutusNama,
    required this.snapshot,
  });

  final PersetujuanRow row;
  final String pemohonNama;
  final String? pemutusNama;
  final Map<String, dynamic> snapshot;
}

/// Item jejak audit Log Aktivitas beserta nama pelaku.
class LogAktivitasDetail {
  const LogAktivitasDetail({
    required this.row,
    required this.penggunaNama,
  });

  final LogAktivitasRow row;
  final String penggunaNama;
}

/// Repositori terpadu Minggu 5: Memutus seluruh 6 jenis aksi sensitif
/// (`hapus_master`, `purchase_order`, `batal_transaksi`, `hasil_opname`,
/// `diskon_lebih`, `ubah_harga_jual`) dan memantau jejak audit `log_aktivitass`.
class PersetujuanRepository {
  PersetujuanRepository(this._db)
      : _stokRepo = StokRepository(_db),
        _pembelianRepo = PembelianRepository(_db),
        _kasirRepo = KasirRepository(_db);

  final AppDatabase _db;
  final StokRepository _stokRepo;
  final PembelianRepository _pembelianRepo;
  final KasirRepository _kasirRepo;
  static const Uuid _uuid = Uuid();

  static Map<String, dynamic> decodeData(String raw) {
    try {
      final d = jsonDecode(raw);
      if (d is Map) {
        return d.map((k, v) => MapEntry(k.toString(), v));
      }
    } on FormatException {
      // Abaikan JSON rusak.
    }
    return const <String, dynamic>{};
  }

  /// Memantau daftar persetujuan (menunggu maupun sudah diputus).
  Stream<List<PersetujuanItemDetail>> watchPersetujuans({
    required String outletId,
    bool onlyMenunggu = false,
  }) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.persetujuans,
        _db.penggunas,
      },
    );

    return trigger.watch().asyncMap((_) async {
      final stmt = _db.select(_db.persetujuans)
        ..where((p) {
          Expression<bool> pred =
              p.outletId.equals(outletId) & p.deletedAt.isNull();
          if (onlyMenunggu) {
            pred = pred & p.status.equals(StatusPersetujuan.menunggu.kode);
          }
          return pred;
        })
        ..orderBy(<OrderingTerm Function(Persetujuans)>[
          (p) => OrderingTerm.desc(p.createdAt),
        ]);
      final rows = await stmt.get();
      if (rows.isEmpty) return const <PersetujuanItemDetail>[];

      final users = {
        for (final u in await (_db.select(_db.penggunas)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          u.id: u.nama,
      };

      return rows
          .map(
            (r) => PersetujuanItemDetail(
              row: r,
              pemohonNama: users[r.dimintaOleh] ?? 'Pegawai',
              pemutusNama:
                  r.diputusOleh != null ? users[r.diputusOleh!] : null,
              snapshot: decodeData(r.dataJson),
            ),
          )
          .toList();
    });
  }

  /// Memutus (Setujui / Tolak) satu permintaan persetujuan secara atomik dan
  /// langsung mengeksekusi efek bisnisnya sesuai jenis aksi sensitif.
  Future<void> putuskan({
    required String outletId,
    required PenggunaRow ownerActor,
    required PersetujuanRow item,
    required bool setujui,
  }) async {
    if (ownerActor.peran != PeranPengguna.pemilik.kode) {
      throw StateError('Hanya Pemilik yang berwenang memutus persetujuan.');
    }
    if (item.status != StatusPersetujuan.menunggu.kode) {
      return;
    }

    if (item.jenis == JenisPersetujuan.purchaseOrder.kode) {
      await _pembelianRepo.putuskanPurchaseOrder(
        outletId: outletId,
        ownerActor: ownerActor,
        poId: item.refId,
        setujui: setujui,
        persetujuanId: item.id,
      );
      return;
    }

    if (item.jenis == JenisPersetujuan.hasilOpname.kode) {
      await _stokRepo.putuskanStokOpname(
        outletId: outletId,
        ownerActor: ownerActor,
        opnameId: item.refId,
        setujui: setujui,
        persetujuanId: item.id,
      );
      return;
    }

    if (item.jenis == JenisPersetujuan.batalTransaksi.kode && setujui) {
      await _kasirRepo.eksekusiBatalPenjualanDisetujui(
        outletId: outletId,
        ownerActor: ownerActor,
        penjualanId: item.refId,
        alasan: item.alasan,
        persetujuanId: item.id,
      );
      return;
    }

    final now = DateTime.now().toUtc();
    final nextStatus = setujui
        ? StatusPersetujuan.disetujui.kode
        : StatusPersetujuan.ditolak.kode;

    await _db.transaction(() async {
      if (setujui && item.jenis == JenisPersetujuan.hapusMaster.kode) {
        if (item.tabelTarget == 'produk') {
          await (_db.update(_db.produks)
                ..where(
                  (p) =>
                      p.id.equals(item.refId) &
                      p.outletId.equals(outletId) &
                      p.deletedAt.isNull(),
                ))
              .write(
            ProduksCompanion(
              deletedAt: Value(now),
              updatedAt: Value(now),
            ),
          );
        } else if (item.tabelTarget == 'supplier') {
          await (_db.update(_db.suppliers)
                ..where(
                  (s) =>
                      s.id.equals(item.refId) &
                      s.outletId.equals(outletId) &
                      s.deletedAt.isNull(),
                ))
              .write(
            SuppliersCompanion(
              deletedAt: Value(now),
              updatedAt: Value(now),
            ),
          );
        }
      }

      await (_db.update(_db.persetujuans)
            ..where((p) => p.id.equals(item.id)))
          .write(
        PersetujuansCompanion(
          status: Value(nextStatus),
          diputusOleh: Value(ownerActor.id),
          diputusPada: Value(now),
          metode: const Value('hp'),
          updatedAt: Value(now),
        ),
      );

      final encoded = jsonEncode(<String, dynamic>{
        'id': item.id,
        'jenis': item.jenis,
        'ref_id': item.refId,
        'status': nextStatus,
        'diputus_oleh': ownerActor.id,
      });
      await _db.into(_db.outboxs).insert(
            OutboxsCompanion.insert(
              id: _uuid.v4(),
              outletId: outletId,
              tabel: 'persetujuan',
              recordId: item.id,
              op: 'upsert',
              payloadJson: encoded,
              createdAt: now,
            ),
          );
      await _db.into(_db.logAktivitass).insert(
            LogAktivitassCompanion.insert(
              id: _uuid.v4(),
              outletId: outletId,
              penggunaId: ownerActor.id,
              aksi: setujui ? 'setujui_${item.jenis}' : 'tolak_${item.jenis}',
              tabel: 'persetujuan',
              refId: item.id,
              sebelumJson: Value(item.dataJson),
              sesudahJson: Value(encoded),
              createdBy: Value(ownerActor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );
    });
  }

  /// Memantau jejak audit `log_aktivitass` terbaru.
  Stream<List<LogAktivitasDetail>> watchLogAktivitas({
    required String outletId,
    int limit = 150,
  }) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.logAktivitass,
        _db.penggunas,
      },
    );
    return trigger.watch().asyncMap((_) async {
      final rows = await (_db.select(_db.logAktivitass)
            ..where((l) => l.outletId.equals(outletId) & l.deletedAt.isNull())
            ..orderBy(<OrderingTerm Function(LogAktivitass)>[
              (l) => OrderingTerm.desc(l.createdAt),
            ])
            ..limit(limit))
          .get();
      if (rows.isEmpty) return const <LogAktivitasDetail>[];

      final users = {
        for (final u in await (_db.select(_db.penggunas)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          u.id: u.nama,
      };

      return rows
          .map(
            (r) => LogAktivitasDetail(
              row: r,
              penggunaNama: users[r.penggunaId] ?? 'Sistem',
            ),
          )
          .toList();
    });
  }
}
