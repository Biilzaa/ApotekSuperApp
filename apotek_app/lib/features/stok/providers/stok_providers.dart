import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/database_provider.dart';
import '../../auth/providers/auth_providers.dart';
import '../data/stok_repository.dart';

/// Provider instance [StokRepository].
final stokRepositoryProvider = Provider<StokRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final authRepo = ref.watch(authRepositoryProvider);
  return StokRepository(db, authRepo);
});

/// Stream ringkasan stok per produk & batch beserta klasifikasi ED real-time.
final produkStokSummariesProvider =
    StreamProvider<List<ProdukStokSummary>>((ref) {
  final repo = ref.watch(stokRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchProdukStokSummaries(outletId: outletId);
});

/// Filter `produkId` opsional untuk tampilan Kartu Stok (`null` = semua produk).
final kartuStokProdukFilterProvider = StateProvider<String?>((ref) => null);

/// Stream daftar mutasi Kartu Stok sesuai filter produk aktif.
final kartuStokEntriesProvider = StreamProvider<List<KartuStokEntry>>((ref) {
  final repo = ref.watch(stokRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  final produkId = ref.watch(kartuStokProdukFilterProvider);
  return repo.watchKartuStok(
    outletId: outletId,
    produkId: produkId,
  );
});

/// Stream riwayat sesi Stok Opname (`SOP-08`).
final stokOpnamesProvider = StreamProvider<List<StokOpnameDetail>>((ref) {
  final repo = ref.watch(stokRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchStokOpnames(outletId);
});

/// Jumlah produk aktif yang stok layak jualnya di bawah `stokMinimum`.
final lowStockCountProvider = Provider<int>((ref) {
  final summaries = ref.watch(produkStokSummariesProvider).valueOrNull;
  if (summaries == null) return 0;
  return summaries.where((s) => s.isBelowMinimum).length;
});

/// Jumlah batch berstok positif yang membutuhkan perhatian ED (`<= 6 bln` atau sudah ED).
final edAlertBatchCountProvider = Provider<int>((ref) {
  final summaries = ref.watch(produkStokSummariesProvider).valueOrNull;
  if (summaries == null) return 0;
  var count = 0;
  for (final s in summaries) {
    for (final b in s.batches) {
      if (b.saldoStrip > 0 && b.edStatus.needsAttention) {
        count++;
      }
    }
  }
  return count;
});
