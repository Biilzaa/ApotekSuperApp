import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/database_provider.dart';
import '../data/kas_repository.dart';

/// Provider instance [KasRepository].
final kasRepositoryProvider = Provider<KasRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return KasRepository(db);
});

/// Stream daftar seluruh shift kasir beserta perhitungan kas seharusnya live.
final shiftsSummaryProvider =
    StreamProvider<List<ShiftSummaryDetail>>((ref) {
  final repo = ref.watch(kasRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchShifts(outletId);
});

/// Stream daftar pengeluaran kas/rekening termasuk Prive Pemilik.
final pengeluaransProvider = StreamProvider<List<PengeluaranDetail>>((ref) {
  final repo = ref.watch(kasRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchPengeluarans(outletId);
});
