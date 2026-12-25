import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/database_provider.dart';
import '../../../core/supabase/sync_service.dart';
import '../data/persetujuan_repository.dart';

/// Provider instance [PersetujuanRepository].
final persetujuanRepositoryProvider = Provider<PersetujuanRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return PersetujuanRepository(db);
});

/// Provider instance [SyncOutboxService].
final syncOutboxServiceProvider = Provider<SyncOutboxService>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return SyncOutboxService(db);
});

/// Stream seluruh permintaan persetujuan Pemilik (menunggu & riwayat).
final allPersetujuansProvider =
    StreamProvider<List<PersetujuanItemDetail>>((ref) {
  final repo = ref.watch(persetujuanRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchPersetujuans(outletId: outletId);
});

/// Stream jejak audit Log Aktivitas terbaru.
final logAktivitasProvider =
    StreamProvider<List<LogAktivitasDetail>>((ref) {
  final repo = ref.watch(persetujuanRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchLogAktivitas(outletId: outletId);
});
