import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/pin_hasher.dart';

/// Hasil percobaan autentikasi PIN pengguna di layar masuk.
class AuthLoginResult {
  const AuthLoginResult.success(PenggunaRow this.pengguna)
      : isSuccess = true,
        errorMessage = null;

  const AuthLoginResult.failure(String this.errorMessage)
      : isSuccess = false,
        pengguna = null;

  final bool isSuccess;
  final PenggunaRow? pengguna;
  final String? errorMessage;
}

/// Repositori autentikasi PIN pengguna, verifikasi PIN pemilik offline,
/// dan manajemen akun pengguna per outlet.
class AuthRepository {
  AuthRepository(this._db);

  final AppDatabase _db;
  static const Uuid _uuid = Uuid();

  static const String _invalidLoginMessage = 'PIN salah atau akun tidak aktif';

  /// Memantau daftar pengguna aktif (`deletedAt == null` dan `aktif == true`),
  /// diurutkan pemilik lebih dulu lalu nama A-Z.
  Stream<List<PenggunaRow>> watchActiveUsers(String outletId) {
    final query = _db.select(_db.penggunas)
      ..where(
        (u) =>
            u.outletId.equals(outletId) &
            u.deletedAt.isNull() &
            u.aktif.equals(true),
      );
    return query.watch().map(_sortOwnerFirstThenName);
  }

  /// Memantau seluruh pengguna non-terhapus (`deletedAt == null`) untuk layar
  /// Kelola Pengguna milik pemilik, diurutkan pemilik lebih dulu lalu nama A-Z.
  Stream<List<PenggunaRow>> watchAllUsers(String outletId) {
    final query = _db.select(_db.penggunas)
      ..where((u) => u.outletId.equals(outletId) & u.deletedAt.isNull());
    return query.watch().map(_sortOwnerFirstThenName);
  }

  /// Memverifikasi login pengguna aktif menggunakan PIN 4-6 digit.
  ///
  /// Mencatat ke `log_aktivitas` bila berhasil, atau mengembalikan pesan ramah
  /// Bahasa Indonesia bila PIN salah / akun tidak aktif.
  Future<AuthLoginResult> loginWithPin({
    required String outletId,
    required String penggunaId,
    required String pin,
  }) async {
    final user = await (_db.select(_db.penggunas)
          ..where(
            (u) =>
                u.id.equals(penggunaId) &
                u.outletId.equals(outletId) &
                u.deletedAt.isNull() &
                u.aktif.equals(true),
          ))
        .getSingleOrNull();

    if (user == null) {
      return const AuthLoginResult.failure(_invalidLoginMessage);
    }

    final isPinMatch = PinHasher.verifyPin(
      inputPin: pin,
      expectedHash: user.pinHash,
      penggunaId: user.id,
      outletId: outletId,
    );

    if (!isPinMatch) {
      return const AuthLoginResult.failure(_invalidLoginMessage);
    }

    final now = DateTime.now().toUtc();
    await _db.into(_db.logAktivitass).insert(
          LogAktivitassCompanion.insert(
            id: _uuid.v4(),
            outletId: outletId,
            penggunaId: user.id,
            aksi: 'login_pin',
            tabel: 'pengguna',
            refId: user.id,
            sesudahJson: Value(
              jsonEncode(<String, dynamic>{
                'id': user.id,
                'nama': user.nama,
                'peran': user.peran,
              }),
            ),
            createdBy: Value(user.id),
            createdAt: now,
            updatedAt: now,
          ),
        );

    return AuthLoginResult.success(user);
  }

  /// Memverifikasi apakah [ownerPin] cocok dengan salah satu pemilik aktif
  /// di [outletId] untuk persetujuan pemilik langsung di tablet (offline-first).
  Future<PenggunaRow?> verifyOwnerPin({
    required String outletId,
    required String ownerPin,
  }) async {
    if (!PinHasher.isValidFormat(ownerPin)) {
      return null;
    }

    final activeOwners = await (_db.select(_db.penggunas)
          ..where(
            (u) =>
                u.outletId.equals(outletId) &
                u.deletedAt.isNull() &
                u.aktif.equals(true) &
                u.peran.equals(PeranPengguna.pemilik.kode),
          ))
        .get();

    for (final owner in activeOwners) {
      final matched = PinHasher.verifyPin(
        inputPin: ownerPin,
        expectedHash: owner.pinHash,
        penggunaId: owner.id,
        outletId: outletId,
      );
      if (matched) {
        return owner;
      }
    }
    return null;
  }

  /// Menambahkan akun pengguna baru (hanya diizinkan bagi aktor berperan pemilik).
  Future<PenggunaRow> createPengguna({
    required PenggunaRow actor,
    required String outletId,
    required String nama,
    required PeranPengguna peran,
    required String pin,
  }) async {
    if (actor.peran != PeranPengguna.pemilik.kode ||
        !actor.aktif ||
        actor.deletedAt != null) {
      throw StateError('Hanya pemilik yang dapat menambah pengguna');
    }

    final cleanNama = nama.trim();
    if (cleanNama.isEmpty) {
      throw ArgumentError.value(nama, 'nama', 'Nama pengguna tidak boleh kosong');
    }
    if (!PinHasher.isValidFormat(pin)) {
      throw ArgumentError.value(
        pin,
        'pin',
        'PIN wajib terdiri dari 4 sampai 6 digit angka',
      );
    }

    final id = _uuid.v4();
    final now = DateTime.now().toUtc();
    final pinHash = PinHasher.hashPin(
      pin: pin,
      penggunaId: id,
      outletId: outletId,
    );

    final row = PenggunaRow(
      id: id,
      outletId: outletId,
      nama: cleanNama,
      peran: peran.kode,
      pinHash: pinHash,
      aktif: true,
      createdBy: actor.id,
      createdAt: now,
      updatedAt: now,
      deletedAt: null,
    );

    return _db.writeWithOutbox<PenggunaRow>(
      outletId: outletId,
      tabel: 'pengguna',
      recordId: id,
      op: 'upsert',
      payload: _penggunaPayload(row),
      penggunaId: actor.id,
      logAksi: 'tambah_pengguna',
      action: () async {
        await _db.into(_db.penggunas).insert(
              PenggunasCompanion.insert(
                id: row.id,
                outletId: row.outletId,
                nama: row.nama,
                peran: row.peran,
                pinHash: row.pinHash,
                aktif: row.aktif,
                createdBy: Value(row.createdBy),
                createdAt: row.createdAt,
                updatedAt: row.updatedAt,
              ),
            );
        return row;
      },
    );
  }

  /// Mengubah nama, PIN, atau status aktif pengguna (khusus pemilik, dengan
  /// perlindungan agar pemilik aktif terakhir tidak pernah bisa dinonaktifkan).
  Future<void> updatePinOrStatus({
    required PenggunaRow actor,
    required String targetPenggunaId,
    String? newNama,
    String? newPin,
    bool? aktif,
  }) async {
    if (actor.peran != PeranPengguna.pemilik.kode ||
        !actor.aktif ||
        actor.deletedAt != null) {
      throw StateError('Hanya pemilik yang dapat mengelola pengguna');
    }

    final cleanNama = newNama?.trim();
    if (cleanNama != null && cleanNama.isEmpty) {
      throw ArgumentError.value(
        newNama,
        'newNama',
        'Nama pengguna tidak boleh kosong',
      );
    }
    if (newPin != null && !PinHasher.isValidFormat(newPin)) {
      throw ArgumentError.value(
        newPin,
        'newPin',
        'PIN wajib terdiri dari 4 sampai 6 digit angka',
      );
    }

    final target = await (_db.select(_db.penggunas)
          ..where(
            (u) =>
                u.id.equals(targetPenggunaId) &
                u.outletId.equals(actor.outletId) &
                u.deletedAt.isNull(),
          ))
        .getSingleOrNull();

    if (target == null) {
      throw StateError('Pengguna tidak ditemukan');
    }

    if (aktif == false &&
        target.aktif &&
        target.peran == PeranPengguna.pemilik.kode) {
      final activeOwners = await (_db.select(_db.penggunas)
            ..where(
              (u) =>
                  u.outletId.equals(target.outletId) &
                  u.deletedAt.isNull() &
                  u.aktif.equals(true) &
                  u.peran.equals(PeranPengguna.pemilik.kode),
            ))
          .get();

      final otherOwners =
          activeOwners.where((u) => u.id != target.id).toList(growable: false);
      if (otherOwners.isEmpty) {
        throw StateError(
          'Tidak dapat menonaktifkan satu-satunya pemilik aktif di apotek',
        );
      }
    }

    final now = DateTime.now().toUtc();
    final updatedPinHash = newPin != null
        ? PinHasher.hashPin(
            pin: newPin,
            penggunaId: target.id,
            outletId: target.outletId,
          )
        : target.pinHash;

    final updatedRow = target.copyWith(
      nama: cleanNama ?? target.nama,
      pinHash: updatedPinHash,
      aktif: aktif ?? target.aktif,
      updatedAt: now,
    );

    await _db.writeWithOutbox<void>(
      outletId: target.outletId,
      tabel: 'pengguna',
      recordId: target.id,
      op: 'upsert',
      payload: _penggunaPayload(updatedRow),
      penggunaId: actor.id,
      logAksi: 'ubah_pengguna',
      sebelum: _penggunaAuditPayload(target),
      action: () async {
        await (_db.update(_db.penggunas)
              ..where((u) => u.id.equals(target.id)))
            .write(
          PenggunasCompanion(
            nama: Value(updatedRow.nama),
            pinHash: Value(updatedRow.pinHash),
            aktif: Value(updatedRow.aktif),
            updatedAt: Value(updatedRow.updatedAt),
          ),
        );
      },
    );
  }

  static List<PenggunaRow> _sortOwnerFirstThenName(List<PenggunaRow> rows) {
    final sorted = List<PenggunaRow>.of(rows);
    sorted.sort((a, b) {
      final aIsOwner = a.peran == PeranPengguna.pemilik.kode ? 0 : 1;
      final bIsOwner = b.peran == PeranPengguna.pemilik.kode ? 0 : 1;
      final roleCmp = aIsOwner.compareTo(bIsOwner);
      if (roleCmp != 0) return roleCmp;
      return a.nama.toLowerCase().compareTo(b.nama.toLowerCase());
    });
    return sorted;
  }

  static Map<String, dynamic> _penggunaPayload(PenggunaRow row) {
    return <String, dynamic>{
      'id': row.id,
      'outlet_id': row.outletId,
      'nama': row.nama,
      'peran': row.peran,
      'pin_hash': row.pinHash,
      'aktif': row.aktif,
      'created_by': row.createdBy,
      'created_at': row.createdAt.toUtc().toIso8601String(),
      'updated_at': row.updatedAt.toUtc().toIso8601String(),
      'deleted_at': row.deletedAt?.toUtc().toIso8601String(),
    };
  }

  static Map<String, dynamic> _penggunaAuditPayload(PenggunaRow row) {
    return <String, dynamic>{
      'id': row.id,
      'outlet_id': row.outletId,
      'nama': row.nama,
      'peran': row.peran,
      'aktif': row.aktif,
      'updated_at': row.updatedAt.toUtc().toIso8601String(),
    };
  }
}
