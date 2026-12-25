import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/database_provider.dart';
import '../../auth/providers/auth_providers.dart';
import '../data/pembelian_repository.dart';

/// Provider instance [PembelianRepository].
final pembelianRepositoryProvider = Provider<PembelianRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final authRepo = ref.watch(authRepositoryProvider);
  return PembelianRepository(db, authRepo);
});

/// Stream daftar Saran Belanja otomatis (`stok < stok_minimum`).
final saranBelanjaProvider = StreamProvider<List<SaranBelanjaItem>>((ref) {
  final repo = ref.watch(pembelianRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchSaranBelanja(outletId: outletId);
});

/// Stream daftar Purchase Order (PO) ke PBF.
final purchaseOrdersProvider =
    StreamProvider<List<PurchaseOrderDetail>>((ref) {
  final repo = ref.watch(pembelianRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchPurchaseOrders(outletId);
});

/// Stream riwayat Penerimaan Faktur PBF.
final penerimaansProvider = StreamProvider<List<PenerimaanDetail>>((ref) {
  final repo = ref.watch(pembelianRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchPenerimaans(outletId);
});

/// Stream daftar Hutang Dagang PBF.
final hutangsProvider = StreamProvider<List<HutangDetail>>((ref) {
  final repo = ref.watch(pembelianRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchHutangs(outletId: outletId);
});

/// Jumlah hutang PBF belum lunas yang jatuh tempo <= 7 hari atau sudah lewat.
final dueSoonHutangCountProvider = Provider<int>((ref) {
  final list = ref.watch(hutangsProvider).valueOrNull;
  if (list == null) return 0;
  return list.where((h) => h.isJatuhTempoDekat).length;
});
