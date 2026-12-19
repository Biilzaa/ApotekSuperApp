import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../auth/providers/auth_providers.dart';
import '../data/supplier_repository.dart';

/// Provider instance [SupplierRepository].
final supplierRepositoryProvider = Provider<SupplierRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final authRepo = ref.watch(authRepositoryProvider);
  return SupplierRepository(db, authRepo);
});

/// Kata kunci pencarian aktif untuk daftar Master Supplier / PBF.
final supplierSearchQueryProvider = StateProvider<String>((ref) => '');

/// Stream daftar supplier aktif yang sudah difilter sesuai [supplierSearchQueryProvider].
final filteredSuppliersProvider = StreamProvider<List<SupplierRow>>((ref) {
  final repo = ref.watch(supplierRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  final query = ref.watch(supplierSearchQueryProvider);
  return repo.watchSuppliers(outletId: outletId, query: query);
});

/// Stream seluruh supplier aktif tanpa filter untuk dropdown/pemilihan PBF & badge ringkasan.
final allActiveSuppliersProvider = StreamProvider<List<SupplierRow>>((ref) {
  final repo = ref.watch(supplierRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchSuppliers(outletId: outletId);
});
