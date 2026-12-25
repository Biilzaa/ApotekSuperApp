import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../auth/providers/auth_providers.dart';
import '../data/kasir_repository.dart';

/// Provider instance [KasirRepository].
final kasirRepositoryProvider = Provider<KasirRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final authRepo = ref.watch(authRepositoryProvider);
  return KasirRepository(db, authRepo);
});

/// Stream katalog obat di Meja Kasir beserta status batch FEFO terdekat.
final katalogKasirProvider = StreamProvider<List<KasirProdukItem>>((ref) {
  final repo = ref.watch(kasirRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchKatalogKasir(outletId: outletId);
});

/// Stream shift kasir yang sedang aktif (`status == 'buka'`).
final activeShiftKasirProvider = StreamProvider<ShiftRow?>((ref) {
  final repo = ref.watch(kasirRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchActiveShift(outletId);
});

/// Stream riwayat struk penjualan kasir.
final riwayatPenjualanProvider =
    StreamProvider<List<PenjualanStrukDetail>>((ref) {
  final repo = ref.watch(kasirRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchRiwayatPenjualan(outletId: outletId);
});

/// Item di dalam keranjang kasir UI.
class KasirCartLine {
  const KasirCartLine({
    required this.produk,
    required this.qtyStrip,
    this.hargaJualOverride,
  });

  final ProdukRow produk;
  final int qtyStrip;
  final int? hargaJualOverride;

  int get hargaEfektif => hargaJualOverride ?? produk.hargaJual;
  int get subtotal => hargaEfektif * qtyStrip;

  KasirCartLine copyWith({
    int? qtyStrip,
    int? hargaJualOverride,
    bool clearOverride = false,
  }) {
    return KasirCartLine(
      produk: produk,
      qtyStrip: qtyStrip ?? this.qtyStrip,
      hargaJualOverride:
          clearOverride ? null : (hargaJualOverride ?? this.hargaJualOverride),
    );
  }
}

/// State keranjang Meja Kasir.
class KasirCartState {
  const KasirCartState({
    this.lines = const <KasirCartLine>[],
    this.diskonPersen = 0,
    this.metode = MetodePembayaran.tunai,
    this.dibayarRupiah = 0,
    this.namaPasien = '',
    this.namaDokter = '',
    this.approvedPersetujuanId,
  });

  final List<KasirCartLine> lines;
  final int diskonPersen;
  final MetodePembayaran metode;
  final int dibayarRupiah;
  final String namaPasien;
  final String namaDokter;
  final String? approvedPersetujuanId;

  int get subtotal => lines.fold<int>(0, (s, l) => s + l.subtotal);
  int get diskonRupiah => (subtotal * diskonPersen) ~/ 100;
  int get total => subtotal - diskonRupiah;
  int get kembalian => metode == MetodePembayaran.qris
      ? 0
      : (dibayarRupiah > total ? dibayarRupiah - total : 0);

  bool get adaWajibResep => lines.any((l) => l.produk.wajibResep);
  bool get adaUbahHarga => lines.any(
        (l) =>
            l.hargaJualOverride != null &&
            l.hargaJualOverride != l.produk.hargaJual,
      );

  KasirCartState copyWith({
    List<KasirCartLine>? lines,
    int? diskonPersen,
    MetodePembayaran? metode,
    int? dibayarRupiah,
    String? namaPasien,
    String? namaDokter,
    String? approvedPersetujuanId,
    bool clearApprovedId = false,
  }) {
    return KasirCartState(
      lines: lines ?? this.lines,
      diskonPersen: diskonPersen ?? this.diskonPersen,
      metode: metode ?? this.metode,
      dibayarRupiah: dibayarRupiah ?? this.dibayarRupiah,
      namaPasien: namaPasien ?? this.namaPasien,
      namaDokter: namaDokter ?? this.namaDokter,
      approvedPersetujuanId: clearApprovedId
          ? null
          : (approvedPersetujuanId ?? this.approvedPersetujuanId),
    );
  }
}

/// Pengelola keranjang Meja Kasir.
class KasirCartNotifier extends StateNotifier<KasirCartState> {
  KasirCartNotifier() : super(const KasirCartState());

  void addItem(ProdukRow produk, {int addStrip = 1, required int maxLayakJual}) {
    if (addStrip <= 0 || maxLayakJual <= 0) return;
    final idx = state.lines.indexWhere((l) => l.produk.id == produk.id);
    final nextLines = List<KasirCartLine>.of(state.lines);
    if (idx == -1) {
      final clamped = addStrip > maxLayakJual ? maxLayakJual : addStrip;
      nextLines.add(KasirCartLine(produk: produk, qtyStrip: clamped));
    } else {
      final cur = nextLines[idx];
      final target = cur.qtyStrip + addStrip;
      final clamped = target > maxLayakJual ? maxLayakJual : target;
      nextLines[idx] = cur.copyWith(qtyStrip: clamped);
    }
    state = state.copyWith(lines: nextLines);
  }

  void setQty(String produkId, int qtyStrip, {required int maxLayakJual}) {
    final nextLines = <KasirCartLine>[];
    for (final l in state.lines) {
      if (l.produk.id != produkId) {
        nextLines.add(l);
      } else if (qtyStrip > 0) {
        final clamped = qtyStrip > maxLayakJual ? maxLayakJual : qtyStrip;
        nextLines.add(l.copyWith(qtyStrip: clamped));
      }
    }
    state = state.copyWith(lines: nextLines);
  }

  void setHargaOverride(String produkId, int? hargaBaru) {
    state = state.copyWith(
      lines: state.lines
          .map(
            (l) => l.produk.id == produkId
                ? (hargaBaru == null
                      ? l.copyWith(clearOverride: true)
                      : l.copyWith(hargaJualOverride: hargaBaru))
                : l,
          )
          .toList(),
    );
  }

  void setDiskonPersen(int persen) {
    state = state.copyWith(diskonPersen: persen.clamp(0, 100));
  }

  void setMetode(MetodePembayaran metode) {
    state = state.copyWith(metode: metode);
  }

  void setDibayar(int nominal) {
    state = state.copyWith(dibayarRupiah: nominal < 0 ? 0 : nominal);
  }

  void setResep({String? namaPasien, String? namaDokter}) {
    state = state.copyWith(
      namaPasien: namaPasien ?? state.namaPasien,
      namaDokter: namaDokter ?? state.namaDokter,
    );
  }

  void setApprovedTicket(String? id) {
    state = state.copyWith(
      approvedPersetujuanId: id,
      clearApprovedId: id == null,
    );
  }

  void clear() {
    state = const KasirCartState();
  }
}

final kasirCartProvider =
    StateNotifierProvider<KasirCartNotifier, KasirCartState>((ref) {
  return KasirCartNotifier();
});
