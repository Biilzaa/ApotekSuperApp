import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../auth/providers/auth_providers.dart';
import '../data/produk_repository.dart';

/// Filter cepat pada daftar produk master obat & alkes.
enum ProdukQuickFilter {
  all,
  wajibResep,
  tanpaBarcode,
}

/// State filter pencarian dan kategori halaman Master Produk.
class ProdukFilterState {
  const ProdukFilterState({
    this.query = '',
    this.golongan,
    this.quickFilter = ProdukQuickFilter.all,
  });

  final String query;
  final GolonganObat? golongan;
  final ProdukQuickFilter quickFilter;

  ProdukFilterState copyWith({
    String? query,
    GolonganObat? golongan,
    bool clearGolongan = false,
    ProdukQuickFilter? quickFilter,
  }) {
    return ProdukFilterState(
      query: query ?? this.query,
      golongan: clearGolongan ? null : (golongan ?? this.golongan),
      quickFilter: quickFilter ?? this.quickFilter,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProdukFilterState &&
        other.query == query &&
        other.golongan == golongan &&
        other.quickFilter == quickFilter;
  }

  @override
  int get hashCode => Object.hash(query, golongan, quickFilter);
}

/// Notifier pengelola [ProdukFilterState].
class ProdukFilterNotifier extends StateNotifier<ProdukFilterState> {
  ProdukFilterNotifier() : super(const ProdukFilterState());

  void setQuery(String query) {
    state = state.copyWith(query: query);
  }

  void setGolongan(GolonganObat? golongan) {
    if (golongan == null) {
      state = state.copyWith(clearGolongan: true);
    } else {
      state = state.copyWith(golongan: golongan);
    }
  }

  void setQuickFilter(ProdukQuickFilter quickFilter) {
    state = state.copyWith(quickFilter: quickFilter);
  }

  void reset() {
    state = const ProdukFilterState();
  }
}

/// Provider instance [ProdukRepository].
final produkRepositoryProvider = Provider<ProdukRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final authRepo = ref.watch(authRepositoryProvider);
  return ProdukRepository(db, authRepo);
});

/// Provider state filter aktif pada daftar Master Produk.
final produkFilterProvider =
    StateNotifierProvider<ProdukFilterNotifier, ProdukFilterState>((ref) {
  return ProdukFilterNotifier();
});

/// Stream daftar produk aktif yang sudah difilter sesuai [produkFilterProvider].
final filteredProduksProvider = StreamProvider<List<ProdukRow>>((ref) {
  final repo = ref.watch(produkRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  final filter = ref.watch(produkFilterProvider);

  return repo.watchProduks(
    outletId: outletId,
    query: filter.query,
    golongan: filter.golongan,
    onlyWajibResep: filter.quickFilter == ProdukQuickFilter.wajibResep,
    onlyTanpaBarcode: filter.quickFilter == ProdukQuickFilter.tanpaBarcode,
  );
});

/// Stream seluruh produk aktif tanpa filter untuk perhitungan badge ringkasan real-time.
final allActiveProduksProvider = StreamProvider<List<ProdukRow>>((ref) {
  final repo = ref.watch(produkRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchProduks(outletId: outletId);
});

/// Peta margin efektif per golongan obat berdasarkan pengaturan outlet aktif.
final effectiveMarginMapProvider = FutureProvider<Map<String, int>>((ref) {
  final repo = ref.watch(produkRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.getEffectiveMarginMap(outletId);
});

/// Stream jumlah permintaan `persetujuans` yang masih berstatus `'menunggu'` di outlet aktif.
final pendingPersetujuanCountProvider = StreamProvider<int>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  final countExp = db.persetujuans.id.count();

  final query = db.selectOnly(db.persetujuans)
    ..addColumns(<Expression<Object>>[countExp])
    ..where(
      db.persetujuans.outletId.equals(outletId) &
          db.persetujuans.deletedAt.isNull() &
          db.persetujuans.status.equals(StatusPersetujuan.menunggu.kode),
    );

  return query
      .map((TypedResult row) => row.read(countExp) ?? 0)
      .watchSingle();
});
