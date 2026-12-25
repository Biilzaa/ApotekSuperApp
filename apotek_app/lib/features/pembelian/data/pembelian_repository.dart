import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/fefo_calculator.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../../auth/data/auth_repository.dart';

/// Item saran belanja otomatis untuk produk yang stok layak jualnya < stokMinimum.
class SaranBelanjaItem {
  const SaranBelanjaItem({
    required this.produk,
    required this.calc,
  });

  final ProdukRow produk;
  final SaranBelanjaItemCalc calc;
}

/// Input draft satu baris barang saat membuat Surat Pesanan (PO).
class PoDraftItemInput {
  const PoDraftItemInput({
    required this.produkId,
    required this.qtyBox,
    this.hargaPerkiraanSatuan,
  });

  final String produkId;
  final int qtyBox;
  final int? hargaPerkiraanSatuan;
}

/// Rincian item PO beserta nama produk.
class PoItemDetail {
  const PoItemDetail({
    required this.item,
    required this.produkNama,
    required this.satuanDasar,
  });

  final PoItemRow item;
  final String produkNama;
  final String satuanDasar;

  int get estimasiSubtotal => item.qtyStrip * item.hargaPerkiraanSatuan;
}

/// Header + rincian item Purchase Order beserta info Supplier PBF.
class PurchaseOrderDetail {
  const PurchaseOrderDetail({
    required this.po,
    required this.supplierNama,
    required this.supplierNoWa,
    required this.items,
    required this.pembuatNama,
  });

  final PurchaseOrderRow po;
  final String supplierNama;
  final String? supplierNoWa;
  final List<PoItemDetail> items;
  final String pembuatNama;

  int get estimasiTotalRupiah =>
      items.fold<int>(0, (s, e) => s + e.estimasiSubtotal);
}

/// Input satu baris barang yang diterima pada faktur PBF (`SOP-05`).
class PenerimaanItemInput {
  const PenerimaanItemInput({
    required this.produkId,
    required this.noBatch,
    required this.tglEd,
    required this.qtyBox,
    this.qtyStripBonus = 0,
    required this.hargaBeliPerSatuan,
    this.selisihCatatan,
  });

  final String produkId;
  final String noBatch;
  final DateTime tglEd;
  final int qtyBox;
  final int qtyStripBonus;
  final int hargaBeliPerSatuan;
  final String? selisihCatatan;
}

/// Rincian faktur penerimaan PBF yang sudah tersimpan.
class PenerimaanDetail {
  const PenerimaanDetail({
    required this.penerimaan,
    required this.supplierNama,
    required this.items,
    required this.produkNamaMap,
  });

  final PenerimaanRow penerimaan;
  final String supplierNama;
  final List<PenerimaanItemRow> items;
  final Map<String, String> produkNamaMap;
}

/// Rincian hutang dagang PBF beserta hitung mundur jatuh tempo.
class HutangDetail {
  const HutangDetail({
    required this.hutang,
    required this.supplierNama,
    required this.noFaktur,
    required this.sisaHariJatuhTempo,
  });

  final HutangRow hutang;
  final String supplierNama;
  final String noFaktur;
  final int sisaHariJatuhTempo;

  bool get isLunas => hutang.status == StatusHutang.lunas.kode;
  bool get isTerlambat => !isLunas && sisaHariJatuhTempo < 0;
  bool get isJatuhTempoDekat => !isLunas && sisaHariJatuhTempo <= 7;
}

/// Repositori Minggu 3: Saran Belanja Otomatis, PO + WhatsApp PBF + Persetujuan,
/// Penerimaan Barang Faktur PBF (tambah Batch + MutasiStok + deteksi harga naik),
/// serta Daftar Hutang & Pelunasan.
class PembelianRepository {
  PembelianRepository(this._db, [AuthRepository? authRepository])
      : _authRepository = authRepository ?? AuthRepository(_db);

  final AppDatabase _db;
  final AuthRepository _authRepository;
  static const Uuid _uuid = Uuid();

  /// Memantau Saran Belanja otomatis (`stok < stok_minimum`) sesuai `SOP-04`.
  Stream<List<SaranBelanjaItem>> watchSaranBelanja({
    required String outletId,
    DateTime? referenceDate,
  }) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.produks,
        _db.batchs,
        _db.mutasiStoks,
        _db.penjualans,
        _db.penjualanItems,
      },
    );

    return trigger.watch().asyncMap((_) async {
      final refDate = referenceDate ?? DateTime.now();
      final today = EdClassifier.dateOnly(refDate);
      final since30Days = refDate.toUtc().subtract(const Duration(days: 30));

      final produks = await (_db.select(_db.produks)
            ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull()))
          .get();
      final batchs = await (_db.select(_db.batchs)
            ..where((b) => b.outletId.equals(outletId) & b.deletedAt.isNull()))
          .get();
      final mutasis = await (_db.select(_db.mutasiStoks)
            ..where((m) => m.outletId.equals(outletId) & m.deletedAt.isNull()))
          .get();

      final batchSaldo = <String, int>{};
      for (final m in mutasis) {
        batchSaldo[m.batchId] = (batchSaldo[m.batchId] ?? 0) + m.qty;
      }

      final sellableByProduk = <String, int>{};
      for (final b in batchs) {
        final saldo = batchSaldo[b.id] ?? 0;
        if (saldo > 0 && EdClassifier.dateOnly(b.tglEd).isAfter(today)) {
          sellableByProduk[b.produkId] =
              (sellableByProduk[b.produkId] ?? 0) + saldo;
        }
      }

      // Hitung penjualan selesai dalam 30 hari terakhir per produk
      final validSales = await (_db.select(_db.penjualans)
            ..where(
              (s) =>
                  s.outletId.equals(outletId) &
                  s.deletedAt.isNull() &
                  s.status.equals(StatusPenjualan.selesai.kode) &
                  s.waktu.isBiggerOrEqualValue(since30Days),
            ))
          .get();
      final validSaleIds = validSales.map((s) => s.id).toSet();
      final sold30ByProduk = <String, int>{};
      if (validSaleIds.isNotEmpty) {
        final saleItems = await (_db.select(_db.penjualanItems)
              ..where(
                (i) =>
                    i.outletId.equals(outletId) &
                    i.penjualanId.isIn(validSaleIds),
              ))
            .get();
        for (final item in saleItems) {
          sold30ByProduk[item.produkId] =
              (sold30ByProduk[item.produkId] ?? 0) + item.qty;
        }
      }

      final items = <SaranBelanjaItem>[];
      for (final p in produks) {
        final stokLayak = sellableByProduk[p.id] ?? 0;
        final calc = SaranBelanjaCalculator.hitung(
          stokLayakJualStrip: stokLayak,
          stokMinimumStrip: p.stokMinimum,
          terjual30HariStrip: sold30ByProduk[p.id] ?? 0,
          isiPerBox: p.isiPerBox,
          hargaBeliPerStrip: p.hargaBeliTerakhir,
        );
        if (calc.perluPesan) {
          items.add(SaranBelanjaItem(produk: p, calc: calc));
        }
      }

      items.sort((a, b) {
        final cmp =
            a.calc.stokLayakJualStrip.compareTo(b.calc.stokLayakJualStrip);
        if (cmp != 0) return cmp;
        return a.produk.nama
            .toLowerCase()
            .compareTo(b.produk.nama.toLowerCase());
      });
      return items;
    });
  }

  /// Memantau daftar Surat Pesanan (PO) ke PBF.
  Stream<List<PurchaseOrderDetail>> watchPurchaseOrders(String outletId) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.purchaseOrders,
        _db.poItems,
        _db.suppliers,
        _db.produks,
        _db.penggunas,
      },
    );

    return trigger.watch().asyncMap((_) async {
      final pos = await (_db.select(_db.purchaseOrders)
            ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull())
            ..orderBy(<OrderingTerm Function(PurchaseOrders)>[
              (p) => OrderingTerm.desc(p.createdAt),
            ]))
          .get();
      if (pos.isEmpty) return const <PurchaseOrderDetail>[];

      final allItems = await (_db.select(_db.poItems)
            ..where((i) => i.outletId.equals(outletId) & i.deletedAt.isNull()))
          .get();
      final suppliers = {
        for (final s in await (_db.select(_db.suppliers)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          s.id: s,
      };
      final produks = {
        for (final p in await (_db.select(_db.produks)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          p.id: p,
      };
      final users = {
        for (final u in await (_db.select(_db.penggunas)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          u.id: u.nama,
      };

      final byPo = <String, List<PoItemDetail>>{};
      for (final i in allItems) {
        final p = produks[i.produkId];
        (byPo[i.poId] ??= <PoItemDetail>[]).add(
          PoItemDetail(
            item: i,
            produkNama: p?.nama ?? 'Produk',
            satuanDasar: p?.satuanDasar ?? 'strip',
          ),
        );
      }

      return pos.map((po) {
        final sup = suppliers[po.supplierId];
        return PurchaseOrderDetail(
          po: po,
          supplierNama: sup?.nama ?? 'Supplier',
          supplierNoWa: sup?.noWa,
          items: byPo[po.id] ?? const <PoItemDetail>[],
          pembuatNama:
              (po.createdBy != null ? users[po.createdBy!] : null) ?? 'Petugas',
        );
      }).toList();
    });
  }

  /// Membuat Purchase Order (PO) baru ke PBF.
  /// - Pemilik atau Pegawai dengan `ownerPin` valid: status langsung `disetujui`.
  /// - Pegawai tanpa PIN Pemilik: status `menunggu_persetujuan` + masuk antrean `persetujuans`.
  Future<PurchaseOrderRow> buatPurchaseOrder({
    required String outletId,
    required PenggunaRow actor,
    required String supplierId,
    required List<PoDraftItemInput> items,
    String? catatan,
    String? ownerPin,
  }) async {
    if (items.isEmpty) {
      throw ArgumentError('Pilih minimal 1 obat untuk dibuatkan PO.');
    }
    for (final i in items) {
      if (i.qtyBox < 1) {
        throw ArgumentError('Jumlah pesanan setiap obat minimal 1 box.');
      }
    }

    PenggunaRow? verifiedOwner;
    if (actor.peran == PeranPengguna.pemilik.kode) {
      verifiedOwner = actor;
    } else if (ownerPin != null && ownerPin.trim().isNotEmpty) {
      verifiedOwner = await _authRepository.verifyOwnerPin(
        outletId: outletId,
        ownerPin: ownerPin.trim(),
      );
      if (verifiedOwner == null) {
        throw ArgumentError('PIN Pemilik tidak sesuai.');
      }
    }

    final now = DateTime.now().toUtc();
    final owner = verifiedOwner;
    final poId = _uuid.v4();

    return _db.transaction<PurchaseOrderRow>(() async {
      final supplier = await (_db.select(_db.suppliers)
            ..where(
              (s) => s.id.equals(supplierId) & s.outletId.equals(outletId),
            )
            ..limit(1))
          .getSingleOrNull();
      if (supplier == null) {
        throw StateError('Supplier PBF tidak ditemukan.');
      }

      final countExp = _db.purchaseOrders.id.count();
      final countRow = await (_db.selectOnly(_db.purchaseOrders)
            ..addColumns(<Expression<Object>>[countExp])
            ..where(_db.purchaseOrders.outletId.equals(outletId)))
          .getSingle();
      final seq = ((countRow.read(countExp) ?? 0) + 1).toString().padLeft(4, '0');
      final yy = (now.year % 100).toString().padLeft(2, '0');
      final mm = now.month.toString().padLeft(2, '0');
      final dd = now.day.toString().padLeft(2, '0');
      final noPo = 'PO-$yy$mm$dd-$seq';

      final produkRows = {
        for (final p in await (_db.select(_db.produks)
              ..where(
                (t) =>
                    t.outletId.equals(outletId) &
                    t.id.isIn(items.map((e) => e.produkId)),
              ))
            .get())
          p.id: p,
      };

      final status = owner != null
          ? StatusPurchaseOrder.disetujui.kode
          : StatusPurchaseOrder.menungguPersetujuan.kode;

      final poRow = PurchaseOrderRow(
        id: poId,
        outletId: outletId,
        noPo: noPo,
        supplierId: supplierId,
        tanggal: now,
        status: status,
        catatan: (catatan != null && catatan.trim().isNotEmpty)
            ? catatan.trim()
            : null,
        disetujuiOleh: owner?.id,
        disetujuiPada: owner != null ? now : null,
        createdBy: actor.id,
        createdAt: now,
        updatedAt: now,
        deletedAt: null,
      );

      await _db.into(_db.purchaseOrders).insert(
            PurchaseOrdersCompanion.insert(
              id: poRow.id,
              outletId: outletId,
              noPo: noPo,
              supplierId: supplierId,
              tanggal: now,
              status: Value(status),
              catatan: Value(poRow.catatan),
              disetujuiOleh: Value(poRow.disetujuiOleh),
              disetujuiPada: Value(poRow.disetujuiPada),
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );

      var estimasiTotal = 0;
      for (final draft in items) {
        final p = produkRows[draft.produkId];
        if (p == null) {
          throw StateError('Produk pada PO tidak ditemukan.');
        }
        final qtyStrip = draft.qtyBox * p.isiPerBox;
        final harga = draft.hargaPerkiraanSatuan ?? p.hargaBeliTerakhir;
        estimasiTotal += qtyStrip * harga;

        await _db.into(_db.poItems).insert(
              PoItemsCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                poId: poId,
                produkId: p.id,
                qtyBox: draft.qtyBox,
                isiPerBox: Value(p.isiPerBox),
                qtyStrip: qtyStrip,
                hargaPerkiraanSatuan: Value(harga),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      final payload = <String, dynamic>{
        'no_po': noPo,
        'supplier_nama': supplier.nama,
        'total_item': items.length,
        'estimasi_total': estimasiTotal,
      };

      if (owner == null) {
        await _db.into(_db.persetujuans).insert(
              PersetujuansCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                jenis: JenisPersetujuan.purchaseOrder.kode,
                tabelTarget: const Value('purchase_order'),
                refId: poId,
                dataJson: jsonEncode(payload),
                alasan: Value(poRow.catatan),
                dimintaOleh: actor.id,
                status: StatusPersetujuan.menunggu.kode,
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
      } else if (actor.peran != PeranPengguna.pemilik.kode) {
        await _db.into(_db.persetujuans).insert(
              PersetujuansCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                jenis: JenisPersetujuan.purchaseOrder.kode,
                tabelTarget: const Value('purchase_order'),
                refId: poId,
                dataJson: jsonEncode(payload),
                alasan: Value(poRow.catatan),
                dimintaOleh: actor.id,
                status: StatusPersetujuan.disetujui.kode,
                diputusOleh: Value(owner.id),
                diputusPada: Value(now),
                metode: const Value('pin'),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      await _writeAudit(
        outletId: outletId,
        tabel: 'purchase_order',
        recordId: poId,
        op: 'upsert',
        payload: payload,
        penggunaId: actor.id,
        aksi: owner != null ? 'buat_po_disetujui' : 'ajukan_po',
        now: now,
      );

      return poRow;
    });
  }

  /// Menyetujui atau menolak PO oleh Pemilik.
  Future<void> putuskanPurchaseOrder({
    required String outletId,
    required PenggunaRow ownerActor,
    required String poId,
    required bool setujui,
    String? persetujuanId,
  }) async {
    if (ownerActor.peran != PeranPengguna.pemilik.kode) {
      throw StateError('Hanya Pemilik yang dapat menyetujui PO.');
    }
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      final po = await (_db.select(_db.purchaseOrders)
            ..where((p) => p.id.equals(poId) & p.outletId.equals(outletId))
            ..limit(1))
          .getSingleOrNull();
      if (po == null) return;
      if (po.status != StatusPurchaseOrder.menungguPersetujuan.kode) return;

      final nextStatus = setujui
          ? StatusPurchaseOrder.disetujui.kode
          : StatusPurchaseOrder.ditolak.kode;
      await (_db.update(_db.purchaseOrders)..where((p) => p.id.equals(poId)))
          .write(
        PurchaseOrdersCompanion(
          status: Value(nextStatus),
          disetujuiOleh: Value(ownerActor.id),
          disetujuiPada: Value(now),
          updatedAt: Value(now),
        ),
      );

      if (persetujuanId != null) {
        await (_db.update(_db.persetujuans)
              ..where((p) => p.id.equals(persetujuanId)))
            .write(
          PersetujuansCompanion(
            status: Value(
              setujui
                  ? StatusPersetujuan.disetujui.kode
                  : StatusPersetujuan.ditolak.kode,
            ),
            diputusOleh: Value(ownerActor.id),
            diputusPada: Value(now),
            metode: const Value('hp'),
            updatedAt: Value(now),
          ),
        );
      }

      await _writeAudit(
        outletId: outletId,
        tabel: 'purchase_order',
        recordId: poId,
        op: 'upsert',
        payload: <String, dynamic>{'id': poId, 'status': nextStatus},
        penggunaId: ownerActor.id,
        aksi: setujui ? 'setujui_po' : 'tolak_po',
        now: now,
      );
    });
  }

  /// Membentuk teks Surat Pesanan siap kirim ke WhatsApp sales PBF (`SOP-04`).
  String formatPesanWhatsAppPo(
    PurchaseOrderDetail detail, {
    required String namaApotek,
    String? alamatApotek,
  }) {
    if (detail.po.status == StatusPurchaseOrder.menungguPersetujuan.kode ||
        detail.po.status == StatusPurchaseOrder.ditolak.kode) {
      throw StateError(
        'PO belum disetujui Pemilik sehingga belum boleh dikirim ke PBF.',
      );
    }
    final buf = StringBuffer()
      ..writeln('*SURAT PESANAN (PO) - ${namaApotek.toUpperCase()}*')
      ..writeln('No. PO: ${detail.po.noPo}')
      ..writeln('Kepada Yth: ${detail.supplierNama}');
    if (alamatApotek != null && alamatApotek.trim().isNotEmpty) {
      buf.writeln('Alamat Kirim: ${alamatApotek.trim()}');
    }
    buf
      ..writeln('')
      ..writeln('Mohon dikirimkan pesanan berikut:');
    for (var i = 0; i < detail.items.length; i++) {
      final item = detail.items[i];
      buf.writeln(
        '${i + 1}. ${item.produkNama} - ${item.item.qtyBox} box (${item.item.qtyStrip} ${item.satuanDasar})',
      );
    }
    buf
      ..writeln('')
      ..writeln(
        'Catatan: Mohon masa kedaluwarsa (ED) minimal 12 bulan. Terima kasih.',
      );
    return buf.toString().trim();
  }

  /// Menandai PO sudah dikirim ke WhatsApp PBF.
  Future<void> tandaiPoDikirimWa({
    required String outletId,
    required PenggunaRow actor,
    required String poId,
  }) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.purchaseOrders)
          ..where((p) => p.id.equals(poId) & p.outletId.equals(outletId)))
        .write(
      PurchaseOrdersCompanion(
        status: Value(StatusPurchaseOrder.dikirimWa.kode),
        updatedAt: Value(now),
      ),
    );
  }

  /// Memantau riwayat Penerimaan Faktur PBF.
  Stream<List<PenerimaanDetail>> watchPenerimaans(String outletId) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.penerimaans,
        _db.penerimaanItems,
        _db.suppliers,
        _db.produks,
      },
    );
    return trigger.watch().asyncMap((_) async {
      final rows = await (_db.select(_db.penerimaans)
            ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull())
            ..orderBy(<OrderingTerm Function(Penerimaans)>[
              (p) => OrderingTerm.desc(p.createdAt),
            ]))
          .get();
      if (rows.isEmpty) return const <PenerimaanDetail>[];

      final items = await (_db.select(_db.penerimaanItems)
            ..where((i) => i.outletId.equals(outletId) & i.deletedAt.isNull()))
          .get();
      final suppliers = {
        for (final s in await (_db.select(_db.suppliers)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          s.id: s.nama,
      };
      final produkNamaMap = {
        for (final p in await (_db.select(_db.produks)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          p.id: p.nama,
      };

      final byId = <String, List<PenerimaanItemRow>>{};
      for (final i in items) {
        (byId[i.penerimaanId] ??= <PenerimaanItemRow>[]).add(i);
      }

      return rows
          .map(
            (r) => PenerimaanDetail(
              penerimaan: r,
              supplierNama: suppliers[r.supplierId] ?? 'Supplier',
              items: byId[r.id] ?? const <PenerimaanItemRow>[],
              produkNamaMap: produkNamaMap,
            ),
          )
          .toList();
    });
  }

  /// Mencatat penerimaan faktur barang dari PBF (`SOP-05`).
  /// Menambah `batchs`, `mutasi_stoks` (`terima`), mendeteksi kenaikan harga beli
  /// (`perluCekHarga = true`), dan membuat `hutangs` (tempo) atau `pengeluarans` (tunai).
  Future<PenerimaanRow> catatPenerimaanBarang({
    required String outletId,
    required PenggunaRow actor,
    required String supplierId,
    String? poId,
    required String noFaktur,
    DateTime? tglFaktur,
    required JenisBayarPenerimaan jenisBayar,
    DateTime? jatuhTempoOverride,
    SumberKas sumberTunai = SumberKas.rekening,
    String? shiftId,
    String? fotoFakturUrl,
    String? catatan,
    required List<PenerimaanItemInput> items,
  }) async {
    final cleanFaktur = noFaktur.trim();
    if (cleanFaktur.isEmpty) {
      throw ArgumentError('Nomor faktur PBF wajib diisi.');
    }
    if (items.isEmpty) {
      throw ArgumentError('Masukkan minimal 1 item obat pada faktur.');
    }

    final now = DateTime.now().toUtc();
    final fakturDate = (tglFaktur ?? now).toUtc();

    return _db.transaction<PenerimaanRow>(() async {
      final supplier = await (_db.select(_db.suppliers)
            ..where(
              (s) => s.id.equals(supplierId) & s.outletId.equals(outletId),
            )
            ..limit(1))
          .getSingleOrNull();
      if (supplier == null) {
        throw StateError('Supplier tidak ditemukan.');
      }

      final produkRows = {
        for (final p in await (_db.select(_db.produks)
              ..where(
                (t) =>
                    t.outletId.equals(outletId) &
                    t.id.isIn(items.map((e) => e.produkId)),
              ))
            .get())
          p.id: p,
      };

      final penerimaanId = _uuid.v4();
      final resolvedJatuhTempo = jenisBayar == JenisBayarPenerimaan.tempo
          ? (jatuhTempoOverride ??
              fakturDate.add(
                Duration(days: supplier.terminHari > 0 ? supplier.terminHari : 30),
              ))
          : null;

      // Hitung total rupiah lebih dulu & validasi setiap baris
      var totalRupiah = 0;
      final prepared = <({
        ProdukRow produk,
        PenerimaanItemInput input,
        int totalStrip,
        int subtotal,
        DateTime cleanEd,
        String cleanBatch,
      })>[];

      for (final item in items) {
        final p = produkRows[item.produkId];
        if (p == null) throw StateError('Produk faktur tidak ditemukan.');
        final cleanBatch = item.noBatch.trim().toUpperCase();
        if (cleanBatch.isEmpty) {
          throw ArgumentError('Nomor batch untuk ${p.nama} wajib diisi.');
        }
        final cleanEd = EdClassifier.dateOnly(item.tglEd);
        if (!cleanEd.isAfter(EdClassifier.dateOnly(fakturDate))) {
          throw ArgumentError(
            'Obat ${p.nama} batch $cleanBatch sudah kedaluwarsa dan wajib ditolak.',
          );
        }
        final totalStrip = StokUnitConverter.toBaseStrip(
          qtyBox: item.qtyBox,
          qtyStrip: item.qtyStripBonus,
          isiPerBox: p.isiPerBox,
        );
        if (totalStrip <= 0) {
          throw ArgumentError('Jumlah terima ${p.nama} minimal 1 satuan.');
        }
        if (item.hargaBeliPerSatuan < 0) {
          throw ArgumentError('Harga beli tidak boleh negatif.');
        }
        final subtotal = totalStrip * item.hargaBeliPerSatuan;
        totalRupiah += subtotal;
        prepared.add((
          produk: p,
          input: item,
          totalStrip: totalStrip,
          subtotal: subtotal,
          cleanEd: cleanEd,
          cleanBatch: cleanBatch,
        ));
      }

      final header = PenerimaanRow(
        id: penerimaanId,
        outletId: outletId,
        supplierId: supplierId,
        poId: poId,
        noFaktur: cleanFaktur,
        tglFaktur: fakturDate,
        jenisBayar: jenisBayar.kode,
        jatuhTempo: resolvedJatuhTempo,
        totalRupiah: totalRupiah,
        fotoFakturUrl: fotoFakturUrl,
        catatan: catatan,
        createdBy: actor.id,
        createdAt: now,
        updatedAt: now,
        deletedAt: null,
      );

      await _db.into(_db.penerimaans).insert(
            PenerimaansCompanion.insert(
              id: header.id,
              outletId: outletId,
              supplierId: supplierId,
              poId: Value(poId),
              noFaktur: cleanFaktur,
              tglFaktur: fakturDate,
              jenisBayar: jenisBayar.kode,
              jatuhTempo: Value(resolvedJatuhTempo),
              totalRupiah: Value(totalRupiah),
              fotoFakturUrl: Value(fotoFakturUrl),
              catatan: Value(catatan),
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );

      for (final row in prepared) {
        final batchId = _uuid.v4();
        await _db.into(_db.batchs).insert(
              BatchsCompanion.insert(
                id: batchId,
                outletId: outletId,
                produkId: row.produk.id,
                noBatch: row.cleanBatch,
                tglEd: row.cleanEd,
                hargaBeliPerSatuan: row.input.hargaBeliPerSatuan,
                penerimaanId: Value(penerimaanId),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        await _db.into(_db.penerimaanItems).insert(
              PenerimaanItemsCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                penerimaanId: penerimaanId,
                produkId: row.produk.id,
                batchId: Value(batchId),
                noBatch: row.cleanBatch,
                tglEd: row.cleanEd,
                qty: row.totalStrip,
                hargaBeliPerSatuan: row.input.hargaBeliPerSatuan,
                subtotal: row.subtotal,
                selisihCatatan: Value(row.input.selisihCatatan),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        await _db.into(_db.mutasiStoks).insert(
              MutasiStoksCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                batchId: batchId,
                produkId: row.produk.id,
                jenis: JenisMutasiStok.terima.kode,
                qty: row.totalStrip,
                refId: Value(penerimaanId),
                keterangan: Value('Faktur $cleanFaktur (${supplier.nama})'),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        // Deteksi kenaikan harga beli (Bab 4.6): tandai perluCekHarga = true
        final hargaBaru = row.input.hargaBeliPerSatuan;
        if (hargaBaru > 0) {
          final naik = row.produk.hargaBeliTerakhir > 0 &&
              hargaBaru > row.produk.hargaBeliTerakhir;
          await (_db.update(_db.produks)
                ..where((p) => p.id.equals(row.produk.id)))
              .write(
            ProduksCompanion(
              hargaBeliTerakhir: Value(hargaBaru),
              perluCekHarga:
                  naik ? const Value(true) : Value(row.produk.perluCekHarga),
              updatedAt: Value(now),
            ),
          );
        }
      }

      if (poId != null) {
        await (_db.update(_db.purchaseOrders)..where((p) => p.id.equals(poId)))
            .write(
          PurchaseOrdersCompanion(
            status: Value(StatusPurchaseOrder.selesai.kode),
            updatedAt: Value(now),
          ),
        );
      }

      if (jenisBayar == JenisBayarPenerimaan.tempo) {
        await _db.into(_db.hutangs).insert(
              HutangsCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                penerimaanId: penerimaanId,
                supplierId: supplierId,
                total: totalRupiah,
                jatuhTempo: resolvedJatuhTempo!,
                status: Value(StatusHutang.belumLunas.kode),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
      } else if (totalRupiah > 0) {
        await _db.into(_db.pengeluarans).insert(
              PengeluaransCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                shiftId: Value(shiftId),
                kategori: KategoriPengeluaran.belanjaPbf.kode,
                jumlah: totalRupiah,
                sumber: sumberTunai.kode,
                waktu: now,
                keterangan: Value(
                  'Faktur Tunai $cleanFaktur - ${supplier.nama}',
                ),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      await _writeAudit(
        outletId: outletId,
        tabel: 'penerimaan',
        recordId: penerimaanId,
        op: 'insert',
        payload: <String, dynamic>{
          'id': penerimaanId,
          'no_faktur': cleanFaktur,
          'jenis_bayar': jenisBayar.kode,
          'total_rupiah': totalRupiah,
        },
        penggunaId: actor.id,
        aksi: 'terima_faktur_pbf',
        now: now,
      );

      return header;
    });
  }

  /// Memantau daftar Hutang PBF beserta sisa hari menuju jatuh tempo.
  Stream<List<HutangDetail>> watchHutangs({
    required String outletId,
    DateTime? referenceDate,
  }) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.hutangs,
        _db.suppliers,
        _db.penerimaans,
      },
    );
    return trigger.watch().asyncMap((_) async {
      final refDate = referenceDate ?? DateTime.now();
      final rows = await (_db.select(_db.hutangs)
            ..where((h) => h.outletId.equals(outletId) & h.deletedAt.isNull()))
          .get();
      if (rows.isEmpty) return const <HutangDetail>[];

      final suppliers = {
        for (final s in await (_db.select(_db.suppliers)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          s.id: s.nama,
      };
      final fakturs = {
        for (final p in await (_db.select(_db.penerimaans)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          p.id: p.noFaktur,
      };

      final list = rows.map((h) {
        final sisa = EdClassifier.sisaHari(
          tglEd: h.jatuhTempo,
          referenceDate: refDate,
        );
        return HutangDetail(
          hutang: h,
          supplierNama: suppliers[h.supplierId] ?? 'Supplier',
          noFaktur: fakturs[h.penerimaanId] ?? '-',
          sisaHariJatuhTempo: sisa,
        );
      }).toList()
        ..sort((a, b) {
          if (a.isLunas != b.isLunas) return a.isLunas ? 1 : -1;
          return a.hutang.jatuhTempo.compareTo(b.hutang.jatuhTempo);
        });
      return list;
    });
  }

  /// Melunasi hutang faktur PBF dan otomatis mencatat `pengeluarans` (`SOP-06`).
  Future<void> lunasiHutang({
    required String outletId,
    required PenggunaRow actor,
    required String hutangId,
    required SumberKas sumberDana,
    String? shiftId,
    String? buktiUrl,
    String? catatan,
  }) async {
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      final hutang = await (_db.select(_db.hutangs)
            ..where((h) => h.id.equals(hutangId) & h.outletId.equals(outletId))
            ..limit(1))
          .getSingleOrNull();
      if (hutang == null) throw StateError('Data hutang tidak ditemukan.');
      if (hutang.status == StatusHutang.lunas.kode) return;

      final supplier = await (_db.select(_db.suppliers)
            ..where((s) => s.id.equals(hutang.supplierId))
            ..limit(1))
          .getSingleOrNull();
      final penerimaan = await (_db.select(_db.penerimaans)
            ..where((p) => p.id.equals(hutang.penerimaanId))
            ..limit(1))
          .getSingleOrNull();

      await (_db.update(_db.hutangs)..where((h) => h.id.equals(hutangId)))
          .write(
        HutangsCompanion(
          status: Value(StatusHutang.lunas.kode),
          tglLunas: Value(now),
          buktiUrl: Value(buktiUrl),
          catatan: Value(catatan),
          updatedAt: Value(now),
        ),
      );

      await _db.into(_db.pengeluarans).insert(
            PengeluaransCompanion.insert(
              id: _uuid.v4(),
              outletId: outletId,
              shiftId: Value(shiftId),
              kategori: KategoriPengeluaran.belanjaPbf.kode,
              jumlah: hutang.total,
              sumber: sumberDana.kode,
              waktu: now,
              keterangan: Value(
                'Pelunasan Faktur ${penerimaan?.noFaktur ?? "-"} (${supplier?.nama ?? "PBF"})${catatan != null && catatan.trim().isNotEmpty ? " - ${catatan.trim()}" : ""}',
              ),
              fotoNotaUrl: Value(buktiUrl),
              hutangId: Value(hutangId),
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await _writeAudit(
        outletId: outletId,
        tabel: 'hutang',
        recordId: hutangId,
        op: 'upsert',
        payload: <String, dynamic>{
          'id': hutangId,
          'status': StatusHutang.lunas.kode,
          'total': RupiahUtils.format(hutang.total),
          'sumber': sumberDana.kode,
        },
        penggunaId: actor.id,
        aksi: 'lunasi_hutang_pbf',
        now: now,
      );
    });
  }

  Future<void> _writeAudit({
    required String outletId,
    required String tabel,
    required String recordId,
    required String op,
    required Map<String, dynamic> payload,
    required String penggunaId,
    required String aksi,
    required DateTime now,
  }) async {
    final encoded = jsonEncode(payload);
    await _db.into(_db.outboxs).insert(
          OutboxsCompanion.insert(
            id: _uuid.v4(),
            outletId: outletId,
            tabel: tabel,
            recordId: recordId,
            op: op,
            payloadJson: encoded,
            percobaan: const Value(0),
            status: const Value('menunggu'),
            createdAt: now,
          ),
        );
    await _db.into(_db.logAktivitass).insert(
          LogAktivitassCompanion.insert(
            id: _uuid.v4(),
            outletId: outletId,
            penggunaId: penggunaId,
            aksi: aksi,
            tabel: tabel,
            refId: recordId,
            sesudahJson: Value(encoded),
            createdBy: Value(penggunaId),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }
}
