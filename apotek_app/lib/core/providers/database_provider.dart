import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/app_database.dart';
import '../db/seed_data.dart';

/// Provider instance tunggal [AppDatabase] lokal yang otomatis ditutup saat dispose.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// ID outlet aktif saat ini (default 1 outlet sesuai cakupan Apotek SuperApp).
final activeOutletIdProvider = StateProvider<String>(
  (ref) => SeedData.defaultOutletId,
);

/// Stream data profil [OutletRow] aktif.
final currentOutletProvider = StreamProvider<OutletRow?>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return (db.select(db.outlets)
        ..where((o) => o.id.equals(outletId) & o.deletedAt.isNull()))
      .watchSingleOrNull();
});

/// Stream jumlah perubahan lokal di `outboxs` yang masih menunggu sinkronisasi ke cloud.
final pendingOutboxCountProvider = StreamProvider<int>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return db.watchPendingOutboxCount(outletId);
});
