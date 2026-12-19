import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/barcode_hid_buffer.dart';
import '../../../core/utils/harga_calculator.dart';
import '../../auth/data/auth_repository.dart';

/// Status hasil aksi hapus master data (produk / supplier) sesuai aturan persetujuan.
enum DeleteMasterStatus {
  deletedImmediately,
  pendingOwnerApproval,
}

/// Hasil terstruktur permintaan hapus master data (`produk` atau `supplier`).
class DeleteMasterOutcome {
  const DeleteMasterOutcome({
    required this.status,
    required this.persetujuanId,
    required this.message,
  });

  final DeleteMasterStatus status;
  final String persetujuanId;
  final String message;
}

/// Repositori master produk obat & alat kesehatan (offline-first + outbox + persetujuan).
class ProdukRepository {
  ProdukRepository(this._db, [AuthRepository? authRepository])
      : _authRepository = authRepository ?? AuthRepository(_db);

  final AppDatabase _db;
  final AuthRepository _authRepository;
  static const Uuid _uuid = Uuid();

  /// Memantau daftar produk aktif (`deletedAt == null`) dengan filter pencarian
  /// nama/barcode/rak (case-insensitive), golongan, wajib resep, atau tanpa barcode.
  /// Diurutkan berdasarkan nama A-Z.
  Stream<List<ProdukRow>> watchProduks({
    required String outletId,
    String query = '',
    GolonganObat? golongan,
    bool onlyWajibResep = false,
    bool onlyTanpaBarcode = false,
  }) {
    final normalizedQuery = query.trim().toLowerCase();

    final stmt = _db.select(_db.produks)
      ..where((p) {
        Expression<bool> predicate =
            p.outletId.equals(outletId) & p.deletedAt.isNull();
        if (golongan != null) {
          predicate = predicate & p.golongan.equals(golongan.kode);
        }
        if (onlyWajibResep) {
          predicate = predicate & p.wajibResep.equals(true);
        }
        if (onlyTanpaBarcode) {
          predicate = predicate & (p.barcode.isNull() | p.barcode.equals(''));
        }
        return predicate;
      });

    return stmt.watch().map((rows) {
      final filtered = normalizedQuery.isEmpty
          ? List<ProdukRow>.of(rows)
          : rows.where((p) {
              final matchNama = p.nama.toLowerCase().contains(normalizedQuery);
              final matchBarcode =
                  (p.barcode ?? '').toLowerCase().contains(normalizedQuery);
              final matchRak =
                  (p.rak ?? '').toLowerCase().contains(normalizedQuery);
              return matchNama || matchBarcode || matchRak;
            }).toList();

      filtered.sort(
        (a, b) => a.nama.toLowerCase().compareTo(b.nama.toLowerCase()),
      );
      return filtered;
    });
  }

  /// Mencari satu produk aktif berdasarkan [barcode] yang sudah di-trim.
  /// Mengembalikan `null` bila [barcode] kosong atau tidak ditemukan.
  Future<ProdukRow?> findByBarcode({
    required String outletId,
    required String barcode,
  }) async {
    final clean = barcode.trim();
    if (clean.isEmpty) {
      return null;
    }

    return (_db.select(_db.produks)
          ..where(
            (p) =>
                p.outletId.equals(outletId) &
                p.deletedAt.isNull() &
                p.barcode.equals(clean),
          )
          ..limit(1))
        .getSingleOrNull();
  }

  /// Menghasilkan kode barcode internal unik berformat `'APT-YYMMDD-NNNN'`
  /// yang dijamin belum dipakai oleh produk aktif lain di [outletId].
  Future<String> generateUniqueInternalBarcode(String outletId) async {
    final countExp = _db.produks.id.count();
    final countQuery = _db.selectOnly(_db.produks)
      ..addColumns(<Expression<Object>>[countExp])
      ..where(_db.produks.outletId.equals(outletId));
    final countRow = await countQuery.getSingle();
    final existingCount = countRow.read(countExp) ?? 0;

    final now = DateTime.now();
    final startSequence = existingCount + 1;

    for (var attempt = 0; attempt < 10000; attempt++) {
      final candidate = BarcodeHidBuffer.generateInternalCode(
        now: now,
        sequence: startSequence + attempt,
      );
      final collision = await findByBarcode(
        outletId: outletId,
        barcode: candidate,
      );
      if (collision == null) {
        return candidate;
      }
    }

    throw StateError('Gagal membuat kode barcode internal unik');
  }

  /// Membaca peta margin per golongan dari tabel `pengaturans` outlet aktif
  /// dengan fallback aman ke [GolonganObat.defaultMarginMap].
  Future<Map<String, int>> getEffectiveMarginMap(String outletId) async {
    final margins = Map<String, int>.of(GolonganObat.defaultMarginMap);
    final pengaturan = await (_db.select(_db.pengaturans)
          ..where(
            (p) => p.outletId.equals(outletId) & p.deletedAt.isNull(),
          )
          ..limit(1))
        .getSingleOrNull();

    if (pengaturan == null) {
      return margins;
    }

    try {
      final decoded = jsonDecode(pengaturan.marginPerGolonganJson);
      if (decoded is Map) {
        for (final entry in decoded.entries) {
          final key = entry.key.toString();
          final rawVal = entry.value;
          final parsed = rawVal is int
              ? rawVal
              : int.tryParse(rawVal?.toString() ?? '');
          if (parsed != null && parsed >= 0) {
            margins[key] = parsed;
          }
        }
      }
    } on FormatException {
      // Gunakan fallback defaultMarginMap bila JSON pengaturan rusak.
    }

    return margins;
  }

  /// Menambahkan master produk baru beserta kalkulasi harga jual otomatis,
  /// validasi keunikan barcode ramah Bahasa Indonesia, dan pencatatan `outbox`.
  Future<ProdukRow> createProduk({
    required String outletId,
    required PenggunaRow actor,
    String? barcode,
    required String nama,
    required GolonganObat golongan,
    String? kategori,
    String satuanDasar = 'strip',
    int isiPerBox = 1,
    int stokMinimum = 0,
    int? marginPersen,
    int hargaBeliTerakhir = 0,
    int? hargaJualManual,
    bool? wajibResep,
    String? rak,
  }) async {
    final cleanNama = nama.trim();
    if (cleanNama.isEmpty) {
      throw ArgumentError.value(nama, 'nama', 'Nama produk tidak boleh kosong');
    }
    if (isiPerBox < 1) {
      throw ArgumentError.value(
        isiPerBox,
        'isiPerBox',
        'Isi per box minimal 1',
      );
    }
    if (stokMinimum < 0) {
      throw ArgumentError.value(
        stokMinimum,
        'stokMinimum',
        'Stok minimum tidak boleh negatif',
      );
    }
    if (hargaBeliTerakhir < 0) {
      throw ArgumentError.value(
        hargaBeliTerakhir,
        'hargaBeliTerakhir',
        'Harga beli tidak boleh negatif',
      );
    }
    if (marginPersen != null && marginPersen < 0) {
      throw ArgumentError.value(
        marginPersen,
        'marginPersen',
        'Margin persen tidak boleh negatif',
      );
    }
    if (hargaJualManual != null && hargaJualManual < 0) {
      throw ArgumentError.value(
        hargaJualManual,
        'hargaJualManual',
        'Harga jual manual tidak boleh negatif',
      );
    }

    final cleanBarcode = _nullIfBlank(barcode);
    if (cleanBarcode != null) {
      final existing = await findByBarcode(
        outletId: outletId,
        barcode: cleanBarcode,
      );
      if (existing != null) {
        throw ArgumentError(
          'Barcode "$cleanBarcode" sudah dipakai oleh ${existing.nama}',
        );
      }
    }

    final effectiveMarginMap = await getEffectiveMarginMap(outletId);
    final appliedMargin = marginPersen ??
        effectiveMarginMap[golongan.kode] ??
        golongan.defaultMarginPersen;

    final int computedHargaJual;
    if (hargaJualManual != null && hargaJualManual > 0) {
      computedHargaJual = hargaJualManual;
    } else if (hargaBeliTerakhir > 0) {
      computedHargaJual = HargaCalculator.hitungHargaJual(
        hargaBeliPerSatuan: hargaBeliTerakhir,
        marginPersen: appliedMargin,
      );
    } else {
      computedHargaJual = 0;
    }

    final cleanSatuan = satuanDasar.trim().isEmpty
        ? AppConstants.defaultSatuanDasar
        : satuanDasar.trim();
    final effectiveWajibResep = wajibResep ?? golongan.defaultWajibResep;
    final id = _uuid.v4();
    final now = DateTime.now().toUtc();

    final row = ProdukRow(
      id: id,
      outletId: outletId,
      barcode: cleanBarcode,
      nama: cleanNama,
      golongan: golongan.kode,
      kategori: _nullIfBlank(kategori),
      satuanDasar: cleanSatuan,
      isiPerBox: isiPerBox,
      stokMinimum: stokMinimum,
      marginPersen: marginPersen,
      hargaBeliTerakhir: hargaBeliTerakhir,
      hargaJual: computedHargaJual,
      perluCekHarga: false,
      wajibResep: effectiveWajibResep,
      rak: _nullIfBlank(rak),
      createdBy: actor.id,
      createdAt: now,
      updatedAt: now,
      deletedAt: null,
    );

    return _db.writeWithOutbox<ProdukRow>(
      outletId: outletId,
      tabel: 'produk',
      recordId: id,
      op: 'upsert',
      payload: _produkPayload(row),
      penggunaId: actor.id,
      logAksi: 'tambah_produk',
      action: () async {
        await _db.into(_db.produks).insert(
              ProduksCompanion.insert(
                id: row.id,
                outletId: row.outletId,
                barcode: Value(row.barcode),
                nama: row.nama,
                golongan: row.golongan,
                kategori: Value(row.kategori),
                satuanDasar: Value(row.satuanDasar),
                isiPerBox: Value(row.isiPerBox),
                stokMinimum: Value(row.stokMinimum),
                marginPersen: Value(row.marginPersen),
                hargaBeliTerakhir: Value(row.hargaBeliTerakhir),
                hargaJual: row.hargaJual,
                perluCekHarga: Value(row.perluCekHarga),
                wajibResep: Value(row.wajibResep),
                rak: Value(row.rak),
                createdBy: Value(row.createdBy),
                createdAt: row.createdAt,
                updatedAt: row.updatedAt,
              ),
            );
        return row;
      },
    );
  }

  /// Memperbarui data master produk beserta deteksi kenaikan harga beli
  /// (`perluCekHarga`) dan pencatatan perubahan ke `outbox` + `log_aktivitas`.
  Future<ProdukRow> updateProduk({
    required String id,
    required PenggunaRow actor,
    String? barcode,
    required String nama,
    required GolonganObat golongan,
    String? kategori,
    String satuanDasar = 'strip',
    int isiPerBox = 1,
    int stokMinimum = 0,
    int? marginPersen,
    int? hargaBeliTerakhir,
    required int hargaJual,
    bool? wajibResep,
    String? rak,
    bool resetPerluCekHarga = true,
  }) async {
    final cleanNama = nama.trim();
    if (cleanNama.isEmpty) {
      throw ArgumentError.value(nama, 'nama', 'Nama produk tidak boleh kosong');
    }
    if (isiPerBox < 1) {
      throw ArgumentError.value(
        isiPerBox,
        'isiPerBox',
        'Isi per box minimal 1',
      );
    }
    if (stokMinimum < 0) {
      throw ArgumentError.value(
        stokMinimum,
        'stokMinimum',
        'Stok minimum tidak boleh negatif',
      );
    }
    if (hargaJual < 0) {
      throw ArgumentError.value(
        hargaJual,
        'hargaJual',
        'Harga jual tidak boleh negatif',
      );
    }
    if (hargaBeliTerakhir != null && hargaBeliTerakhir < 0) {
      throw ArgumentError.value(
        hargaBeliTerakhir,
        'hargaBeliTerakhir',
        'Harga beli tidak boleh negatif',
      );
    }
    if (marginPersen != null && marginPersen < 0) {
      throw ArgumentError.value(
        marginPersen,
        'marginPersen',
        'Margin persen tidak boleh negatif',
      );
    }

    final lama = await (_db.select(_db.produks)
          ..where(
            (p) =>
                p.id.equals(id) &
                p.outletId.equals(actor.outletId) &
                p.deletedAt.isNull(),
          ))
        .getSingleOrNull();

    if (lama == null) {
      throw StateError('Produk tidak ditemukan atau sudah dihapus');
    }

    final cleanBarcode = _nullIfBlank(barcode);
    if (cleanBarcode != null) {
      final existing = await findByBarcode(
        outletId: lama.outletId,
        barcode: cleanBarcode,
      );
      if (existing != null && existing.id != id) {
        throw ArgumentError(
          'Barcode "$cleanBarcode" sudah dipakai oleh ${existing.nama}',
        );
      }
    }

    final nextHargaBeli = hargaBeliTerakhir ?? lama.hargaBeliTerakhir;
    final naikHargaBeli = hargaBeliTerakhir != null &&
        HargaCalculator.perluCekHarga(
          hargaBeliLama: lama.hargaBeliTerakhir,
          hargaBeliBaru: hargaBeliTerakhir,
        );

    final bool nextPerluCekHarga;
    if (naikHargaBeli && hargaJual == lama.hargaJual && !resetPerluCekHarga) {
      nextPerluCekHarga = true;
    } else if (resetPerluCekHarga) {
      nextPerluCekHarga = false;
    } else {
      nextPerluCekHarga = lama.perluCekHarga;
    }

    final cleanSatuan = satuanDasar.trim().isEmpty
        ? AppConstants.defaultSatuanDasar
        : satuanDasar.trim();
    final now = DateTime.now().toUtc();

    final updated = ProdukRow(
      id: lama.id,
      outletId: lama.outletId,
      barcode: cleanBarcode,
      nama: cleanNama,
      golongan: golongan.kode,
      kategori: _nullIfBlank(kategori),
      satuanDasar: cleanSatuan,
      isiPerBox: isiPerBox,
      stokMinimum: stokMinimum,
      marginPersen: marginPersen,
      hargaBeliTerakhir: nextHargaBeli,
      hargaJual: hargaJual,
      perluCekHarga: nextPerluCekHarga,
      wajibResep: wajibResep ?? lama.wajibResep,
      rak: _nullIfBlank(rak),
      createdBy: lama.createdBy,
      createdAt: lama.createdAt,
      updatedAt: now,
      deletedAt: null,
    );

    return _db.writeWithOutbox<ProdukRow>(
      outletId: lama.outletId,
      tabel: 'produk',
      recordId: lama.id,
      op: 'upsert',
      payload: _produkPayload(updated),
      penggunaId: actor.id,
      logAksi: 'ubah_produk',
      sebelum: _produkPayload(lama),
      action: () async {
        await (_db.update(_db.produks)..where((p) => p.id.equals(lama.id)))
            .write(
          ProduksCompanion(
            barcode: Value(updated.barcode),
            nama: Value(updated.nama),
            golongan: Value(updated.golongan),
            kategori: Value(updated.kategori),
            satuanDasar: Value(updated.satuanDasar),
            isiPerBox: Value(updated.isiPerBox),
            stokMinimum: Value(updated.stokMinimum),
            marginPersen: Value(updated.marginPersen),
            hargaBeliTerakhir: Value(updated.hargaBeliTerakhir),
            hargaJual: Value(updated.hargaJual),
            perluCekHarga: Value(updated.perluCekHarga),
            wajibResep: Value(updated.wajibResep),
            rak: Value(updated.rak),
            updatedAt: Value(updated.updatedAt),
          ),
        );
        return updated;
      },
    );
  }

  /// Menghapus master produk (soft-delete) yang wajib melalui mekanisme `persetujuan`:
  /// - Langsung disetujui & dihapus bila [actor] adalah pemilik atau [ownerPin] valid.
  /// - Dicatat berstatus `menunggu` (data belum dihapus) bila [actor] pegawai tanpa [ownerPin].
  Future<DeleteMasterOutcome> deleteProduk({
    required String id,
    required PenggunaRow actor,
    String? ownerPin,
    String? alasan,
  }) async {
    if (!actor.aktif || actor.deletedAt != null) {
      throw StateError('Akun pengguna tidak aktif');
    }

    final target = await (_db.select(_db.produks)
          ..where(
            (p) =>
                p.id.equals(id) &
                p.outletId.equals(actor.outletId) &
                p.deletedAt.isNull(),
          ))
        .getSingleOrNull();

    if (target == null) {
      throw StateError('Produk tidak ditemukan atau sudah dihapus');
    }

    PenggunaRow? approver;
    if (actor.peran == PeranPengguna.pemilik.kode) {
      approver = actor;
    } else if (ownerPin != null && ownerPin.isNotEmpty) {
      approver = await _authRepository.verifyOwnerPin(
        outletId: target.outletId,
        ownerPin: ownerPin,
      );
      if (approver == null) {
        throw ArgumentError('PIN Pemilik tidak sesuai');
      }
    }

    final cleanAlasan = _nullIfBlank(alasan);
    final persetujuanId = _uuid.v4();
    final now = DateTime.now().toUtc();
    final snapshotData = <String, dynamic>{
      'id': target.id,
      'nama': target.nama,
      'barcode': target.barcode,
      'harga_jual': target.hargaJual,
    };

    if (approver != null) {
      final resolvedApprover = approver;
      return _db.transaction<DeleteMasterOutcome>(() async {
        await _db.into(_db.persetujuans).insert(
              PersetujuansCompanion.insert(
                id: persetujuanId,
                outletId: target.outletId,
                jenis: JenisPersetujuan.hapusMaster.kode,
                tabelTarget: const Value('produk'),
                refId: target.id,
                dataJson: jsonEncode(snapshotData),
                alasan: Value(cleanAlasan),
                dimintaOleh: actor.id,
                status: StatusPersetujuan.disetujui.kode,
                diputusOleh: Value(resolvedApprover.id),
                diputusPada: Value(now),
                metode: const Value('pin'),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        final persetujuanPayload = <String, dynamic>{
          'id': persetujuanId,
          'outlet_id': target.outletId,
          'jenis': JenisPersetujuan.hapusMaster.kode,
          'tabel_target': 'produk',
          'ref_id': target.id,
          'data_json': snapshotData,
          'alasan': cleanAlasan,
          'diminta_oleh': actor.id,
          'status': StatusPersetujuan.disetujui.kode,
          'diputus_oleh': resolvedApprover.id,
          'diputus_pada': now.toIso8601String(),
          'metode': 'pin',
          'created_by': actor.id,
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
          'deleted_at': null,
        };

        await _db.into(_db.outboxs).insert(
              OutboxsCompanion.insert(
                id: _uuid.v4(),
                outletId: target.outletId,
                tabel: 'persetujuan',
                recordId: persetujuanId,
                op: 'upsert',
                payloadJson: jsonEncode(persetujuanPayload),
                percobaan: const Value(0),
                status: const Value('menunggu'),
                createdAt: now,
              ),
            );

        await (_db.update(_db.produks)..where((p) => p.id.equals(target.id)))
            .write(
          ProduksCompanion(
            deletedAt: Value(now),
            updatedAt: Value(now),
          ),
        );

        final softDeletePayload = <String, dynamic>{
          'id': target.id,
          'outlet_id': target.outletId,
          'deleted_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
        };

        await _db.into(_db.outboxs).insert(
              OutboxsCompanion.insert(
                id: _uuid.v4(),
                outletId: target.outletId,
                tabel: 'produk',
                recordId: target.id,
                op: 'soft_delete',
                payloadJson: jsonEncode(softDeletePayload),
                percobaan: const Value(0),
                status: const Value('menunggu'),
                createdAt: now,
              ),
            );

        await _db.into(_db.logAktivitass).insert(
              LogAktivitassCompanion.insert(
                id: _uuid.v4(),
                outletId: target.outletId,
                penggunaId: actor.id,
                aksi: 'hapus_produk',
                tabel: 'produk',
                refId: target.id,
                sebelumJson: Value(jsonEncode(_produkPayload(target))),
                sesudahJson: Value(
                  jsonEncode(<String, dynamic>{
                    ...softDeletePayload,
                    'persetujuan_id': persetujuanId,
                    'diputus_oleh': resolvedApprover.id,
                    'metode': 'pin',
                  }),
                ),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        return DeleteMasterOutcome(
          status: DeleteMasterStatus.deletedImmediately,
          persetujuanId: persetujuanId,
          message: 'Produk "${target.nama}" berhasil dihapus.',
        );
      });
    }

    final pendingPayload = <String, dynamic>{
      'id': persetujuanId,
      'outlet_id': target.outletId,
      'jenis': JenisPersetujuan.hapusMaster.kode,
      'tabel_target': 'produk',
      'ref_id': target.id,
      'data_json': snapshotData,
      'alasan': cleanAlasan,
      'diminta_oleh': actor.id,
      'status': StatusPersetujuan.menunggu.kode,
      'diputus_oleh': null,
      'diputus_pada': null,
      'metode': null,
      'created_by': actor.id,
      'created_at': now.toIso8601String(),
      'updated_at': now.toIso8601String(),
      'deleted_at': null,
    };

    return _db.writeWithOutbox<DeleteMasterOutcome>(
      outletId: target.outletId,
      tabel: 'persetujuan',
      recordId: persetujuanId,
      op: 'upsert',
      payload: pendingPayload,
      penggunaId: actor.id,
      logAksi: 'minta_hapus_produk',
      action: () async {
        await _db.into(_db.persetujuans).insert(
              PersetujuansCompanion.insert(
                id: persetujuanId,
                outletId: target.outletId,
                jenis: JenisPersetujuan.hapusMaster.kode,
                tabelTarget: const Value('produk'),
                refId: target.id,
                dataJson: jsonEncode(snapshotData),
                alasan: Value(cleanAlasan),
                dimintaOleh: actor.id,
                status: StatusPersetujuan.menunggu.kode,
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        return DeleteMasterOutcome(
          status: DeleteMasterStatus.pendingOwnerApproval,
          persetujuanId: persetujuanId,
          message:
              'Permintaan hapus "${target.nama}" dikirim untuk menunggu persetujuan pemilik.',
        );
      },
    );
  }

  static String? _nullIfBlank(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static Map<String, dynamic> _produkPayload(ProdukRow row) {
    return <String, dynamic>{
      'id': row.id,
      'outlet_id': row.outletId,
      'barcode': row.barcode,
      'nama': row.nama,
      'golongan': row.golongan,
      'kategori': row.kategori,
      'satuan_dasar': row.satuanDasar,
      'isi_per_box': row.isiPerBox,
      'stok_minimum': row.stokMinimum,
      'margin_persen': row.marginPersen,
      'harga_beli_terakhir': row.hargaBeliTerakhir,
      'harga_jual': row.hargaJual,
      'perlu_cek_harga': row.perluCekHarga,
      'wajib_resep': row.wajibResep,
      'rak': row.rak,
      'created_by': row.createdBy,
      'created_at': row.createdAt.toUtc().toIso8601String(),
      'updated_at': row.updatedAt.toUtc().toIso8601String(),
      'deleted_at': row.deletedAt?.toUtc().toIso8601String(),
    };
  }
}
