import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/fefo_calculator.dart';
import '../../auth/data/auth_repository.dart';

/// Detail saldo satu batch spesifik beserta klasifikasi tanggal kedaluwarsanya.
class BatchStokItem {
  const BatchStokItem({
    required this.batch,
    required this.saldoStrip,
    required this.edStatus,
    required this.sisaHari,
  });

  final BatchRow batch;
  final int saldoStrip;
  final EdStatus edStatus;
  final int sisaHari;
}

/// Ringkasan stok per produk yang dihitung murni dari penjumlahan `mutasi_stoks`.
class ProdukStokSummary {
  const ProdukStokSummary({
    required this.produk,
    required this.batches,
    required this.totalStokStrip,
    required this.stokLayakJualStrip,
    required this.stokKedaluwarsaStrip,
    required this.nearestSellableEd,
    required this.worstActiveEdStatus,
    required this.nilaiPersediaanRupiah,
  });

  final ProdukRow produk;
  final List<BatchStokItem> batches;
  final int totalStokStrip;
  final int stokLayakJualStrip;
  final int stokKedaluwarsaStrip;
  final DateTime? nearestSellableEd;
  final EdStatus worstActiveEdStatus;
  final int nilaiPersediaanRupiah;

  bool get isBelowMinimum => stokLayakJualStrip < produk.stokMinimum;
}

/// Baris kartu stok kronologis lengkap dengan saldo berjalan (`saldoSetelahStrip`).
class KartuStokEntry {
  const KartuStokEntry({
    required this.mutasi,
    required this.produkNama,
    required this.satuanDasar,
    required this.isiPerBox,
    required this.noBatch,
    required this.tglEd,
    required this.petugasNama,
    required this.saldoSetelahStrip,
  });

  final MutasiStokRow mutasi;
  final String produkNama;
  final String satuanDasar;
  final int isiPerBox;
  final String noBatch;
  final DateTime tglEd;
  final String petugasNama;
  final int saldoSetelahStrip;
}

/// Rincian item perhitungan fisik per batch pada sesi Stok Opname (`SOP-08`).
class OpnameItemDetail {
  const OpnameItemDetail({
    required this.item,
    required this.produkNama,
    required this.rak,
    required this.isiPerBox,
    required this.satuanDasar,
    required this.noBatch,
    required this.tglEd,
  });

  final OpnameItemRow item;
  final String produkNama;
  final String? rak;
  final int isiPerBox;
  final String satuanDasar;
  final String noBatch;
  final DateTime tglEd;

  int get nilaiSelisihRupiah => item.selisihQty * item.hargaBeliSatuan;
}

/// Header + rincian sesi Stok Opname beserta ringkasan selisih qty & rupiah.
class StokOpnameDetail {
  const StokOpnameDetail({
    required this.header,
    required this.items,
    required this.pembuatNama,
    required this.penyetujuNama,
  });

  final StokOpnameRow header;
  final List<OpnameItemDetail> items;
  final String pembuatNama;
  final String? penyetujuNama;

  int get totalSelisihQty =>
      items.fold<int>(0, (sum, e) => sum + e.item.selisihQty);

  int get nilaiSelisihRupiah =>
      items.fold<int>(0, (sum, e) => sum + e.nilaiSelisihRupiah);
}

/// Repositori Minggu 2 (Stok per Batch, Peringatan ED, Kartu Stok, Pemusnahan/Retur)
/// dan Minggu 6 (Stok Opname SOP-08).
///
/// Seluruh perubahan saldo stok HANYA terjadi melalui penambahan baris baru ke
/// tabel `mutasi_stoks` (append-only).
class StokRepository {
  StokRepository(this._db, [AuthRepository? authRepository])
      : _authRepository = authRepository ?? AuthRepository(_db);

  final AppDatabase _db;
  final AuthRepository _authRepository;
  static const Uuid _uuid = Uuid();

  /// Membaca ambang peringatan ED `[kuningBulan, merahBulan]` dari pengaturan outlet.
  Future<(int, int)> _readEdThresholds(String outletId) async {
    final row = await (_db.select(_db.pengaturans)
          ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull())
          ..limit(1))
        .getSingleOrNull();
    if (row == null) return (6, 3);
    try {
      final decoded = jsonDecode(row.peringatanEdBulanJson);
      if (decoded is List && decoded.length >= 2) {
        final kuning = int.tryParse(decoded[0].toString()) ?? 6;
        final merah = int.tryParse(decoded[1].toString()) ?? 3;
        return (kuning, merah);
      }
    } on FormatException {
      // Fallback ke [6, 3].
    }
    return (6, 3);
  }

  /// Menghitung saldo per `batchId` dari seluruh baris `mutasi_stoks` di [outletId].
  Future<Map<String, int>> getBatchSaldoMap(String outletId) async {
    final rows = await (_db.select(_db.mutasiStoks)
          ..where((m) => m.outletId.equals(outletId) & m.deletedAt.isNull()))
        .get();
    final map = <String, int>{};
    for (final r in rows) {
      map[r.batchId] = (map[r.batchId] ?? 0) + r.qty;
    }
    return map;
  }

  /// Memantau ringkasan stok per produk & batch secara reaktif.
  Stream<List<ProdukStokSummary>> watchProdukStokSummaries({
    required String outletId,
    DateTime? referenceDate,
  }) {
    // Gunakan trigger gabungan ketika tabel produks, batchs, mutasi_stoks, atau pengaturans berubah.
    final triggerQuery = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.produks,
        _db.batchs,
        _db.mutasiStoks,
        _db.pengaturans,
      },
    );

    return triggerQuery.watch().asyncMap((_) async {
      final refDate = referenceDate ?? DateTime.now();
      final (kuningBulan, merahBulan) = await _readEdThresholds(outletId);

      final produks = await (_db.select(_db.produks)
            ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull()))
          .get();
      final batchs = await (_db.select(_db.batchs)
            ..where((b) => b.outletId.equals(outletId) & b.deletedAt.isNull()))
          .get();
      final saldoMap = await getBatchSaldoMap(outletId);

      final batchesByProduk = <String, List<BatchRow>>{};
      for (final b in batchs) {
        (batchesByProduk[b.produkId] ??= <BatchRow>[]).add(b);
      }

      final summaries = <ProdukStokSummary>[];
      for (final p in produks) {
        final rawBatches = batchesByProduk[p.id] ?? const <BatchRow>[];
        final items = rawBatches.map((b) {
          final saldo = saldoMap[b.id] ?? 0;
          final status = EdClassifier.classify(
            tglEd: b.tglEd,
            referenceDate: refDate,
            kuningBulan: kuningBulan,
            merahBulan: merahBulan,
          );
          final sisa = EdClassifier.sisaHari(
            tglEd: b.tglEd,
            referenceDate: refDate,
          );
          return BatchStokItem(
            batch: b,
            saldoStrip: saldo,
            edStatus: status,
            sisaHari: sisa,
          );
        }).toList()
          ..sort((a, b) => a.batch.tglEd.compareTo(b.batch.tglEd));

        var totalStok = 0;
        var layakJual = 0;
        var kedaluwarsa = 0;
        var nilaiRupiah = 0;
        DateTime? nearestEd;
        var worstStatus = EdStatus.aman;

        for (final item in items) {
          totalStok += item.saldoStrip;
          if (item.saldoStrip > 0) {
            nilaiRupiah += item.saldoStrip * item.batch.hargaBeliPerSatuan;
            if (item.edStatus.isBlockedForSale) {
              kedaluwarsa += item.saldoStrip;
            } else {
              layakJual += item.saldoStrip;
              if (nearestEd == null || item.batch.tglEd.isBefore(nearestEd)) {
                nearestEd = item.batch.tglEd;
              }
            }
            if (item.edStatus.index > worstStatus.index) {
              worstStatus = item.edStatus;
            }
          }
        }

        summaries.add(
          ProdukStokSummary(
            produk: p,
            batches: items,
            totalStokStrip: totalStok,
            stokLayakJualStrip: layakJual,
            stokKedaluwarsaStrip: kedaluwarsa,
            nearestSellableEd: nearestEd,
            worstActiveEdStatus: worstStatus,
            nilaiPersediaanRupiah: nilaiRupiah,
          ),
        );
      }

      summaries.sort(
        (a, b) =>
            a.produk.nama.toLowerCase().compareTo(b.produk.nama.toLowerCase()),
      );
      return summaries;
    });
  }

  /// Memantau Kartu Stok kronologis beserta perhitungan saldo berjalan akurat.
  Stream<List<KartuStokEntry>> watchKartuStok({
    required String outletId,
    String? produkId,
    String? batchId,
    int limit = 250,
  }) {
    final triggerQuery = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.mutasiStoks,
        _db.produks,
        _db.batchs,
        _db.penggunas,
      },
    );

    return triggerQuery.watch().asyncMap((_) async {
      final produks = {
        for (final p in await (_db.select(_db.produks)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          p.id: p,
      };
      final batchs = {
        for (final b in await (_db.select(_db.batchs)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          b.id: b,
      };
      final users = {
        for (final u in await (_db.select(_db.penggunas)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          u.id: u.nama,
      };

      final stmt = _db.select(_db.mutasiStoks)
        ..where((m) {
          Expression<bool> pred =
              m.outletId.equals(outletId) & m.deletedAt.isNull();
          if (produkId != null && produkId.isNotEmpty) {
            pred = pred & m.produkId.equals(produkId);
          }
          if (batchId != null && batchId.isNotEmpty) {
            pred = pred & m.batchId.equals(batchId);
          }
          return pred;
        })
        ..orderBy(<OrderingTerm Function(MutasiStoks)>[
          (m) => OrderingTerm.asc(m.createdAt),
          (m) => OrderingTerm.asc(m.id),
        ]);

      final rows = await stmt.get();
      final runningSaldoByKey = <String, int>{};
      final entries = <KartuStokEntry>[];

      for (final m in rows) {
        final key = (batchId != null && batchId.isNotEmpty)
            ? m.batchId
            : m.produkId;
        final nextSaldo = (runningSaldoByKey[key] ?? 0) + m.qty;
        runningSaldoByKey[key] = nextSaldo;

        final p = produks[m.produkId];
        final b = batchs[m.batchId];
        entries.add(
          KartuStokEntry(
            mutasi: m,
            produkNama: p?.nama ?? 'Produk (${m.produkId})',
            satuanDasar: p?.satuanDasar ?? AppConstants.defaultSatuanDasar,
            isiPerBox: p?.isiPerBox ?? 1,
            noBatch: b?.noBatch ?? '-',
            tglEd: b?.tglEd ?? m.createdAt,
            petugasNama:
                (m.createdBy != null ? users[m.createdBy!] : null) ?? 'Sistem',
            saldoSetelahStrip: nextSaldo,
          ),
        );
      }

      final reversed = entries.reversed.toList();
      if (reversed.length > limit) {
        return reversed.sublist(0, limit);
      }
      return reversed;
    });
  }

  /// Menambahkan batch saldo awal atau penerimaan manual dengan konversi box/strip.
  Future<BatchRow> tambahBatchStokAwal({
    required String outletId,
    required PenggunaRow actor,
    required String produkId,
    required String noBatch,
    required DateTime tglEd,
    int qtyBox = 0,
    int qtyStrip = 0,
    required int hargaBeliPerSatuan,
    String? keterangan,
  }) async {
    final cleanBatch = noBatch.trim().toUpperCase();
    if (cleanBatch.isEmpty) {
      throw ArgumentError('Nomor batch wajib diisi.');
    }
    if (hargaBeliPerSatuan < 0) {
      throw ArgumentError('Harga beli tidak boleh negatif.');
    }

    final produk = await (_db.select(_db.produks)
          ..where((p) => p.id.equals(produkId) & p.outletId.equals(outletId))
          ..limit(1))
        .getSingleOrNull();
    if (produk == null) {
      throw StateError('Produk tidak ditemukan.');
    }

    final totalStrip = StokUnitConverter.toBaseStrip(
      qtyBox: qtyBox,
      qtyStrip: qtyStrip,
      isiPerBox: produk.isiPerBox,
    );
    if (totalStrip <= 0) {
      throw ArgumentError('Jumlah stok masuk minimal 1 ${produk.satuanDasar}.');
    }

    final now = DateTime.now().toUtc();
    final normalizedEd = EdClassifier.dateOnly(tglEd);

    return _db.transaction<BatchRow>(() async {
      final existing = await (_db.select(_db.batchs)
            ..where(
              (b) =>
                  b.outletId.equals(outletId) &
                  b.produkId.equals(produkId) &
                  b.noBatch.equals(cleanBatch) &
                  b.deletedAt.isNull(),
            )
            ..limit(1))
          .getSingleOrNull();

      final BatchRow targetBatch;
      if (existing != null) {
        targetBatch = existing;
      } else {
        final batchId = _uuid.v4();
        targetBatch = BatchRow(
          id: batchId,
          outletId: outletId,
          produkId: produkId,
          noBatch: cleanBatch,
          tglEd: normalizedEd,
          hargaBeliPerSatuan: hargaBeliPerSatuan,
          penerimaanId: null,
          createdBy: actor.id,
          createdAt: now,
          updatedAt: now,
          deletedAt: null,
        );
        await _db.into(_db.batchs).insert(
              BatchsCompanion.insert(
                id: targetBatch.id,
                outletId: outletId,
                produkId: produkId,
                noBatch: cleanBatch,
                tglEd: normalizedEd,
                hargaBeliPerSatuan: hargaBeliPerSatuan,
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      final mutasiId = _uuid.v4();
      final ket = (keterangan != null && keterangan.trim().isNotEmpty)
          ? keterangan.trim()
          : 'Input batch $cleanBatch';

      await _db.into(_db.mutasiStoks).insert(
            MutasiStoksCompanion.insert(
              id: mutasiId,
              outletId: outletId,
              batchId: targetBatch.id,
              produkId: produkId,
              jenis: JenisMutasiStok.terima.kode,
              qty: totalStrip,
              keterangan: Value(ket),
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );

      final payload = <String, dynamic>{
        'batch_id': targetBatch.id,
        'produk_id': produkId,
        'no_batch': cleanBatch,
        'tgl_ed': normalizedEd.toIso8601String(),
        'qty_strip': totalStrip,
        'harga_beli_per_satuan': hargaBeliPerSatuan,
      };

      await _insertOutboxAndLog(
        outletId: outletId,
        tabel: 'mutasi_stok',
        recordId: mutasiId,
        op: 'insert',
        payload: payload,
        penggunaId: actor.id,
        aksi: 'tambah_stok_batch',
        now: now,
      );

      return targetBatch;
    });
  }

  /// Mencatat pemusnahan obat kedaluwarsa/rusak (`musnah`) atau retur ke PBF
  /// (`retur_supplier`) sesuai `SOP-07`. Mencegah saldo negatif.
  Future<void> catatMutasiKeluarBatch({
    required String outletId,
    required PenggunaRow actor,
    required String batchId,
    required JenisMutasiStok jenis,
    required int qtyStripKeluar,
    required String alasan,
  }) async {
    if (jenis != JenisMutasiStok.musnah &&
        jenis != JenisMutasiStok.returSupplier) {
      throw ArgumentError('Jenis mutasi keluar harus Pemusnahan atau Retur PBF.');
    }
    if (qtyStripKeluar <= 0) {
      throw ArgumentError('Jumlah barang keluar minimal 1 satuan.');
    }
    if (alasan.trim().isEmpty) {
      throw ArgumentError('Alasan pemusnahan atau retur wajib diisi.');
    }

    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      final batch = await (_db.select(_db.batchs)
            ..where((b) => b.id.equals(batchId) & b.outletId.equals(outletId))
            ..limit(1))
          .getSingleOrNull();
      if (batch == null) {
        throw StateError('Batch tidak ditemukan.');
      }

      final saldoMap = await getBatchSaldoMap(outletId);
      final currentSaldo = saldoMap[batchId] ?? 0;
      if (qtyStripKeluar > currentSaldo) {
        throw StateError(
          'Jumlah keluar ($qtyStripKeluar) melebihi saldo batch saat ini ($currentSaldo).',
        );
      }

      final mutasiId = _uuid.v4();
      await _db.into(_db.mutasiStoks).insert(
            MutasiStoksCompanion.insert(
              id: mutasiId,
              outletId: outletId,
              batchId: batchId,
              produkId: batch.produkId,
              jenis: jenis.kode,
              qty: -qtyStripKeluar,
              keterangan: Value(alasan.trim()),
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await _insertOutboxAndLog(
        outletId: outletId,
        tabel: 'mutasi_stok',
        recordId: mutasiId,
        op: 'insert',
        payload: <String, dynamic>{
          'id': mutasiId,
          'batch_id': batchId,
          'produk_id': batch.produkId,
          'jenis': jenis.kode,
          'qty': -qtyStripKeluar,
          'keterangan': alasan.trim(),
        },
        penggunaId: actor.id,
        aksi: jenis.kode,
        now: now,
      );
    });
  }

  /// Memantau riwayat sesi Stok Opname (`SOP-08`) beserta item selisihnya.
  Stream<List<StokOpnameDetail>> watchStokOpnames(String outletId) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.stokOpnames,
        _db.opnameItems,
        _db.produks,
        _db.batchs,
        _db.penggunas,
      },
    );

    return trigger.watch().asyncMap((_) async {
      final headers = await (_db.select(_db.stokOpnames)
            ..where((s) => s.outletId.equals(outletId) & s.deletedAt.isNull())
            ..orderBy(<OrderingTerm Function(StokOpnames)>[
              (s) => OrderingTerm.desc(s.createdAt),
            ]))
          .get();
      if (headers.isEmpty) return const <StokOpnameDetail>[];

      final allItems = await (_db.select(_db.opnameItems)
            ..where((i) => i.outletId.equals(outletId) & i.deletedAt.isNull()))
          .get();
      final produks = {
        for (final p in await (_db.select(_db.produks)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          p.id: p,
      };
      final batchs = {
        for (final b in await (_db.select(_db.batchs)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          b.id: b,
      };
      final users = {
        for (final u in await (_db.select(_db.penggunas)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          u.id: u.nama,
      };

      final itemsByOpname = <String, List<OpnameItemDetail>>{};
      for (final item in allItems) {
        final p = produks[item.produkId];
        final b = batchs[item.batchId];
        (itemsByOpname[item.opnameId] ??= <OpnameItemDetail>[]).add(
          OpnameItemDetail(
            item: item,
            produkNama: p?.nama ?? 'Produk',
            rak: p?.rak,
            isiPerBox: p?.isiPerBox ?? 1,
            satuanDasar: p?.satuanDasar ?? 'strip',
            noBatch: b?.noBatch ?? '-',
            tglEd: b?.tglEd ?? item.createdAt,
          ),
        );
      }

      return headers.map((h) {
        return StokOpnameDetail(
          header: h,
          items: itemsByOpname[h.id] ?? const <OpnameItemDetail>[],
          pembuatNama:
              (h.createdBy != null ? users[h.createdBy!] : null) ?? 'Petugas',
          penyetujuNama:
              h.disetujuiOleh != null ? users[h.disetujuiOleh!] : null,
        );
      }).toList();
    });
  }

  /// Membuat sesi Stok Opname baru (`SOP-08`).
  /// - Pemilik atau Pegawai dengan `ownerPin` valid: langsung disetujui & menyesuaikan `mutasi_stoks`.
  /// - Pegawai tanpa PIN Pemilik: masuk antrean `persetujuans` (`hasil_opname`) tanpa mengubah stok dulu.
  Future<StokOpnameRow> buatDanAjukanStokOpname({
    required String outletId,
    required PenggunaRow actor,
    String? rakFilter,
    String? catatan,
    required Map<String, int> qtyFisikPerBatchId,
    String? ownerPin,
  }) async {
    if (qtyFisikPerBatchId.isEmpty) {
      throw ArgumentError('Pilih minimal satu batch untuk dihitung.');
    }
    for (final entry in qtyFisikPerBatchId.entries) {
      if (entry.value < 0) {
        throw ArgumentError('Jumlah fisik stok opname tidak boleh negatif.');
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
    final opnameId = _uuid.v4();
    final owner = verifiedOwner;
    final isApprovedNow = owner != null;
    final cleanRak =
        (rakFilter != null && rakFilter.trim().isNotEmpty) ? rakFilter.trim() : null;

    return _db.transaction<StokOpnameRow>(() async {
      final saldoMap = await getBatchSaldoMap(outletId);
      final batchRows = await (_db.select(_db.batchs)
            ..where(
              (b) =>
                  b.outletId.equals(outletId) &
                  b.id.isIn(qtyFisikPerBatchId.keys),
            ))
          .get();
      if (batchRows.isEmpty) {
        throw StateError('Data batch stok opname tidak ditemukan.');
      }

      final header = StokOpnameRow(
        id: opnameId,
        outletId: outletId,
        tanggal: now,
        rakFilter: cleanRak,
        status: isApprovedNow
            ? StatusStokOpname.disetujui.kode
            : StatusStokOpname.menungguPersetujuan.kode,
        catatan: (catatan != null && catatan.trim().isNotEmpty)
            ? catatan.trim()
            : null,
        disetujuiOleh: owner?.id,
        disetujuiPada: isApprovedNow ? now : null,
        createdBy: actor.id,
        createdAt: now,
        updatedAt: now,
        deletedAt: null,
      );

      await _db.into(_db.stokOpnames).insert(
            StokOpnamesCompanion.insert(
              id: header.id,
              outletId: outletId,
              tanggal: now,
              rakFilter: Value(header.rakFilter),
              status: Value(header.status),
              catatan: Value(header.catatan),
              disetujuiOleh: Value(header.disetujuiOleh),
              disetujuiPada: Value(header.disetujuiPada),
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );

      var totalSelisihQty = 0;
      var nilaiSelisihRupiah = 0;

      for (final b in batchRows) {
        final sistem = saldoMap[b.id] ?? 0;
        final fisik = qtyFisikPerBatchId[b.id] ?? sistem;
        final selisih = fisik - sistem;
        totalSelisihQty += selisih;
        nilaiSelisihRupiah += selisih * b.hargaBeliPerSatuan;

        await _db.into(_db.opnameItems).insert(
              OpnameItemsCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                opnameId: opnameId,
                produkId: b.produkId,
                batchId: b.id,
                qtySistem: sistem,
                qtyFisik: fisik,
                selisihQty: selisih,
                hargaBeliSatuan: Value(b.hargaBeliPerSatuan),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        if (owner != null && selisih != 0) {
          await _db.into(_db.mutasiStoks).insert(
                MutasiStoksCompanion.insert(
                  id: _uuid.v4(),
                  outletId: outletId,
                  batchId: b.id,
                  produkId: b.produkId,
                  jenis: JenisMutasiStok.opname.kode,
                  qty: selisih,
                  refId: Value(opnameId),
                  keterangan: Value(
                    'Stok Opname (${cleanRak ?? "Semua Rak"})',
                  ),
                  createdBy: Value(owner.id),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
        }
      }

      final summaryData = <String, dynamic>{
        'opname_id': opnameId,
        'rak_filter': cleanRak ?? 'Semua Rak',
        'jumlah_batch': batchRows.length,
        'total_selisih_qty': totalSelisihQty,
        'nilai_selisih_rupiah': nilaiSelisihRupiah,
      };

      if (!isApprovedNow) {
        final persetujuanId = _uuid.v4();
        await _db.into(_db.persetujuans).insert(
              PersetujuansCompanion.insert(
                id: persetujuanId,
                outletId: outletId,
                jenis: JenisPersetujuan.hasilOpname.kode,
                tabelTarget: const Value('stok_opname'),
                refId: opnameId,
                dataJson: jsonEncode(summaryData),
                alasan: Value(header.catatan),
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
                jenis: JenisPersetujuan.hasilOpname.kode,
                tabelTarget: const Value('stok_opname'),
                refId: opnameId,
                dataJson: jsonEncode(summaryData),
                alasan: Value(header.catatan),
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

      await _insertOutboxAndLog(
        outletId: outletId,
        tabel: 'stok_opname',
        recordId: opnameId,
        op: 'upsert',
        payload: summaryData,
        penggunaId: actor.id,
        aksi: isApprovedNow ? 'opname_disetujui' : 'ajukan_stok_opname',
        now: now,
      );

      return header;
    });
  }

  /// Menyetujui atau menolak pengajuan Stok Opname secara idempoten (oleh Pemilik).
  Future<void> putuskanStokOpname({
    required String outletId,
    required PenggunaRow ownerActor,
    required String opnameId,
    required bool setujui,
    String? persetujuanId,
  }) async {
    if (ownerActor.peran != PeranPengguna.pemilik.kode) {
      throw StateError('Hanya Pemilik yang dapat memutus hasil Stok Opname.');
    }

    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      final header = await (_db.select(_db.stokOpnames)
            ..where((s) => s.id.equals(opnameId) & s.outletId.equals(outletId))
            ..limit(1))
          .getSingleOrNull();
      if (header == null) {
        throw StateError('Data Stok Opname tidak ditemukan.');
      }
      if (header.status == StatusStokOpname.disetujui.kode ||
          header.status == StatusStokOpname.ditolak.kode) {
        return; // Idempotent guard
      }

      final nextStatus = setujui
          ? StatusStokOpname.disetujui.kode
          : StatusStokOpname.ditolak.kode;

      await (_db.update(_db.stokOpnames)..where((s) => s.id.equals(opnameId)))
          .write(
        StokOpnamesCompanion(
          status: Value(nextStatus),
          disetujuiOleh: Value(ownerActor.id),
          disetujuiPada: Value(now),
          updatedAt: Value(now),
        ),
      );

      if (setujui) {
        final items = await (_db.select(_db.opnameItems)
              ..where((i) => i.opnameId.equals(opnameId)))
            .get();
        for (final item in items) {
          if (item.selisihQty != 0) {
            await _db.into(_db.mutasiStoks).insert(
                  MutasiStoksCompanion.insert(
                    id: _uuid.v4(),
                    outletId: outletId,
                    batchId: item.batchId,
                    produkId: item.produkId,
                    jenis: JenisMutasiStok.opname.kode,
                    qty: item.selisihQty,
                    refId: Value(opnameId),
                    keterangan: Value(
                      'Penyesuaian Opname (${header.rakFilter ?? "Semua Rak"})',
                    ),
                    createdBy: Value(ownerActor.id),
                    createdAt: now,
                    updatedAt: now,
                  ),
                );
          }
        }
      }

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

      await _insertOutboxAndLog(
        outletId: outletId,
        tabel: 'stok_opname',
        recordId: opnameId,
        op: 'upsert',
        payload: <String, dynamic>{
          'id': opnameId,
          'status': nextStatus,
          'diputus_oleh': ownerActor.id,
        },
        penggunaId: ownerActor.id,
        aksi: setujui ? 'setujui_stok_opname' : 'tolak_stok_opname',
        now: now,
      );
    });
  }

  Future<void> _insertOutboxAndLog({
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
