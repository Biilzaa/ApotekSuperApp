import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/utils/fefo_calculator.dart';

/// Ringkasan satu shift untuk panel pantauan kas di Dashboard Pemilik.
class DashboardShiftItem {
  const DashboardShiftItem({
    required this.shift,
    required this.petugasNama,
  });

  final ShiftRow shift;
  final String petugasNama;
}

/// Ringkasan harian lengkap untuk Dashboard Pemilik (`rancangan_dan_sop.md` Bab 4.8).
class DashboardOwnerSummary {
  const DashboardOwnerSummary({
    required this.omzetHariIni,
    required this.omzetTunaiHariIni,
    required this.omzetQrisHariIni,
    required this.hppHariIni,
    required this.jumlahTransaksiHariIni,
    required this.pengeluaranOperasionalHariIni,
    required this.priveHariIni,
    required this.persetujuanTertundaCount,
    required this.stokMenipisCount,
    required this.batchMendekatiEdCount,
    required this.batchSudahEdCount,
    required this.hutangJatuhTempo7HariCount,
    required this.hutangJatuhTempo7HariRupiah,
    required this.recentShifts,
  });

  final int omzetHariIni;
  final int omzetTunaiHariIni;
  final int omzetQrisHariIni;
  final int hppHariIni;
  final int jumlahTransaksiHariIni;
  final int pengeluaranOperasionalHariIni;
  final int priveHariIni;

  final int persetujuanTertundaCount;
  final int stokMenipisCount;
  final int batchMendekatiEdCount;
  final int batchSudahEdCount;
  final int hutangJatuhTempo7HariCount;
  final int hutangJatuhTempo7HariRupiah;

  final List<DashboardShiftItem> recentShifts;

  int get labaKotorHariIni => omzetHariIni - hppHariIni;
  int get totalPeringatanEd => batchMendekatiEdCount + batchSudahEdCount;
}

/// Repositori Minggu 6: Dashboard Harian Pemilik Apotek (100% dihitung dari
/// transaksi, HPP batch FEFO, shift, stok, ED, hutang, dan persetujuan nyata).
class DashboardRepository {
  DashboardRepository(this._db);

  final AppDatabase _db;

  Stream<DashboardOwnerSummary> watchSummary({
    required String outletId,
    DateTime? referenceDate,
  }) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.penjualans,
        _db.penjualanItems,
        _db.pengeluarans,
        _db.shifts,
        _db.persetujuans,
        _db.produks,
        _db.batchs,
        _db.mutasiStoks,
        _db.hutangs,
        _db.pengaturans,
        _db.penggunas,
      },
    );

    return trigger.watch().asyncMap((_) async {
      final refDate = referenceDate ?? DateTime.now();
      final today = EdClassifier.dateOnly(refDate);

      // 1. Omzet & Laba Kotor Hari Ini
      final sales = await (_db.select(_db.penjualans)
            ..where(
              (p) =>
                  p.outletId.equals(outletId) &
                  p.deletedAt.isNull() &
                  p.status.equals(StatusPenjualan.selesai.kode),
            ))
          .get();

      final todaySales = sales
          .where((s) => EdClassifier.dateOnly(s.waktu.toLocal()) == today ||
              EdClassifier.dateOnly(s.waktu) == today)
          .toList();

      var omzet = 0;
      var tunai = 0;
      var qris = 0;
      final todaySaleIds = <String>{};
      for (final s in todaySales) {
        todaySaleIds.add(s.id);
        omzet += s.total;
        if (s.metode == MetodePembayaran.qris.kode) {
          qris += s.total;
        } else {
          tunai += s.total;
        }
      }

      var hpp = 0;
      if (todaySaleIds.isNotEmpty) {
        final saleItems = await (_db.select(_db.penjualanItems)
              ..where((i) => i.penjualanId.isIn(todaySaleIds)))
            .get();
        for (final i in saleItems) {
          hpp += i.hpp * i.qty;
        }
      }

      // 2. Pengeluaran & Prive Hari Ini
      final expenses = await (_db.select(_db.pengeluarans)
            ..where((e) => e.outletId.equals(outletId) & e.deletedAt.isNull()))
          .get();
      var expOps = 0;
      var prive = 0;
      for (final e in expenses) {
        final isToday = EdClassifier.dateOnly(e.waktu.toLocal()) == today ||
            EdClassifier.dateOnly(e.waktu) == today;
        if (!isToday) continue;
        if (e.kategori == KategoriPengeluaran.prive.kode) {
          prive += e.jumlah;
        } else if (e.kategori != KategoriPengeluaran.belanjaPbf.kode) {
          expOps += e.jumlah;
        }
      }

      // 3. Persetujuan Tertunda
      final countExp = _db.persetujuans.id.count();
      final pendingRow = await (_db.selectOnly(_db.persetujuans)
            ..addColumns(<Expression<Object>>[countExp])
            ..where(
              _db.persetujuans.outletId.equals(outletId) &
                  _db.persetujuans.deletedAt.isNull() &
                  _db.persetujuans.status
                      .equals(StatusPersetujuan.menunggu.kode),
            ))
          .getSingle();
      final pendingCount = pendingRow.read(countExp) ?? 0;

      // 4. Stok Menipis & Peringatan ED
      var kuningBln = 6;
      var merahBln = 3;
      final peng = await (_db.select(_db.pengaturans)
            ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull())
            ..limit(1))
          .getSingleOrNull();
      if (peng != null) {
        try {
          final d = jsonDecode(peng.peringatanEdBulanJson);
          if (d is List && d.length >= 2) {
            kuningBln = int.tryParse('${d[0]}') ?? 6;
            merahBln = int.tryParse('${d[1]}') ?? 3;
          }
        } on FormatException {
          // Fallback [6, 3].
        }
      }

      final produks = await (_db.select(_db.produks)
            ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull()))
          .get();
      final batchs = await (_db.select(_db.batchs)
            ..where((b) => b.outletId.equals(outletId) & b.deletedAt.isNull()))
          .get();
      final mutasis = await (_db.select(_db.mutasiStoks)
            ..where((m) => m.outletId.equals(outletId) & m.deletedAt.isNull()))
          .get();

      final saldoBatch = <String, int>{};
      for (final m in mutasis) {
        saldoBatch[m.batchId] = (saldoBatch[m.batchId] ?? 0) + m.qty;
      }

      final sellableProduk = <String, int>{};
      var mendekatiEd = 0;
      var sudahEd = 0;
      for (final b in batchs) {
        final s = saldoBatch[b.id] ?? 0;
        if (s <= 0) continue;
        final st = EdClassifier.classify(
          tglEd: b.tglEd,
          referenceDate: refDate,
          kuningBulan: kuningBln,
          merahBulan: merahBln,
        );
        if (st == EdStatus.kedaluwarsa) {
          sudahEd++;
        } else {
          sellableProduk[b.produkId] = (sellableProduk[b.produkId] ?? 0) + s;
          if (st == EdStatus.mendekati6Bulan || st == EdStatus.kritis3Bulan) {
            mendekatiEd++;
          }
        }
      }

      var menipis = 0;
      for (final p in produks) {
        if ((sellableProduk[p.id] ?? 0) < p.stokMinimum) {
          menipis++;
        }
      }

      // 5. Hutang Jatuh Tempo <= 7 Hari
      final hutangs = await (_db.select(_db.hutangs)
            ..where(
              (h) =>
                  h.outletId.equals(outletId) &
                  h.deletedAt.isNull() &
                  h.status.equals(StatusHutang.belumLunas.kode),
            ))
          .get();
      var hutang7Count = 0;
      var hutang7Rp = 0;
      for (final h in hutangs) {
        final sisa = EdClassifier.sisaHari(
          tglEd: h.jatuhTempo,
          referenceDate: refDate,
        );
        if (sisa <= 7) {
          hutang7Count++;
          hutang7Rp += h.total;
        }
      }

      // 6. 5 Shift Terbaru
      final users = {
        for (final u in await (_db.select(_db.penggunas)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          u.id: u.nama,
      };
      final shifts = await (_db.select(_db.shifts)
            ..where((s) => s.outletId.equals(outletId) & s.deletedAt.isNull())
            ..orderBy(<OrderingTerm Function(Shifts)>[
              (s) => OrderingTerm.desc(s.waktuBuka),
            ])
            ..limit(5))
          .get();

      return DashboardOwnerSummary(
        omzetHariIni: omzet,
        omzetTunaiHariIni: tunai,
        omzetQrisHariIni: qris,
        hppHariIni: hpp,
        jumlahTransaksiHariIni: todaySales.length,
        pengeluaranOperasionalHariIni: expOps,
        priveHariIni: prive,
        persetujuanTertundaCount: pendingCount,
        stokMenipisCount: menipis,
        batchMendekatiEdCount: mendekatiEd,
        batchSudahEdCount: sudahEd,
        hutangJatuhTempo7HariCount: hutang7Count,
        hutangJatuhTempo7HariRupiah: hutang7Rp,
        recentShifts: shifts
            .map(
              (s) => DashboardShiftItem(
                shift: s,
                petugasNama: users[s.penggunaBuka] ?? 'Petugas',
              ),
            )
            .toList(),
      );
    });
  }
}

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref.watch(appDatabaseProvider));
});

final dashboardSummaryProvider =
    StreamProvider<DashboardOwnerSummary>((ref) {
  final repo = ref.watch(dashboardRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchSummary(outletId: outletId);
});
