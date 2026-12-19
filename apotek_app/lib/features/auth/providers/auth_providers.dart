import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../data/auth_repository.dart';

/// Provider instance [AuthRepository].
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return AuthRepository(db);
});

/// Stream pengguna aktif di outlet saat ini (pemilik dulu, lalu A-Z).
final activeUsersProvider = StreamProvider<List<PenggunaRow>>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchActiveUsers(outletId);
});

/// Stream seluruh pengguna belum dihapus di outlet saat ini (untuk Kelola Pengguna).
final allUsersProvider = StreamProvider<List<PenggunaRow>>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return repo.watchAllUsers(outletId);
});

/// Pengelola sesi pengguna yang sedang masuk pada perangkat.
class CurrentUserNotifier extends StateNotifier<PenggunaRow?> {
  CurrentUserNotifier(this._ref) : super(null);

  final Ref _ref;

  /// Mencoba login menggunakan [penggunaId] dan [pin]; mengisi [state] bila berhasil.
  Future<AuthLoginResult> login(String penggunaId, String pin) async {
    final repo = _ref.read(authRepositoryProvider);
    final outletId = _ref.read(activeOutletIdProvider);
    final result = await repo.loginWithPin(
      outletId: outletId,
      penggunaId: penggunaId,
      pin: pin,
    );
    if (result.isSuccess) {
      state = result.pengguna;
    }
    return result;
  }

  /// Mengakhiri sesi pengguna saat ini (ganti shift / kunci layar).
  void logout() {
    state = null;
  }
}

/// Provider pengguna yang sedang login saat ini (`null` jika belum login).
final currentUserProvider =
    StateNotifierProvider<CurrentUserNotifier, PenggunaRow?>((ref) {
  return CurrentUserNotifier(ref);
});
