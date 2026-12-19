import 'package:apotek_app/core/constants/app_constants.dart';
import 'package:apotek_app/core/db/app_database.dart';
import 'package:apotek_app/core/db/seed_data.dart';
import 'package:apotek_app/core/providers/database_provider.dart';
import 'package:apotek_app/features/auth/data/auth_repository.dart';
import 'package:apotek_app/features/auth/providers/auth_providers.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late AuthRepository authRepo;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureInitialData(db);
    authRepo = AuthRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  Future<PenggunaRow> getBudi() async {
    return (await (db.select(db.penggunas)
              ..where((u) => u.id.equals(SeedData.pemilikBudiId)))
            .getSingle());
  }

  Future<PenggunaRow> getRina() async {
    return (await (db.select(db.penggunas)
              ..where((u) => u.id.equals(SeedData.pegawaiRinaId)))
            .getSingle());
  }

  group('watchActiveUsers & watchAllUsers', () {
    test('mengurutkan pemilik lebih dulu lalu pegawai sesuai abjad A-Z', () async {
      final activeUsers =
          await authRepo.watchActiveUsers(SeedData.defaultOutletId).first;

      expect(activeUsers, hasLength(3));
      expect(activeUsers[0].nama, 'Pak Budi');
      expect(activeUsers[0].peran, PeranPengguna.pemilik.kode);
      expect(activeUsers[1].nama, 'Dodi');
      expect(activeUsers[2].nama, 'Rina');
    });

    test('menyembunyikan pengguna nonaktif dari watchActiveUsers tetapi tetap ada di watchAllUsers', () async {
      final budi = await getBudi();
      await authRepo.updatePinOrStatus(
        actor: budi,
        targetPenggunaId: SeedData.pegawaiDodiId,
        aktif: false,
      );

      final activeUsers =
          await authRepo.watchActiveUsers(SeedData.defaultOutletId).first;
      final allUsers =
          await authRepo.watchAllUsers(SeedData.defaultOutletId).first;

      expect(activeUsers.map((u) => u.id), isNot(contains(SeedData.pegawaiDodiId)));
      expect(allUsers.map((u) => u.id), contains(SeedData.pegawaiDodiId));
    });
  });

  group('loginWithPin', () {
    test('login PIN benar mengembalikan success dan mencatat log_aktivitas login_pin', () async {
      final result = await authRepo.loginWithPin(
        outletId: SeedData.defaultOutletId,
        penggunaId: SeedData.pegawaiRinaId,
        pin: '111111',
      );

      expect(result.isSuccess, isTrue);
      expect(result.pengguna?.id, SeedData.pegawaiRinaId);
      expect(result.errorMessage, isNull);

      final logs = await db.select(db.logAktivitass).get();
      expect(logs, hasLength(1));
      expect(logs.single.aksi, 'login_pin');
      expect(logs.single.tabel, 'pengguna');
      expect(logs.single.refId, SeedData.pegawaiRinaId);
      expect(logs.single.penggunaId, SeedData.pegawaiRinaId);
    });

    test('login PIN salah mengembalikan failure ramah Bahasa Indonesia tanpa crash', () async {
      final result = await authRepo.loginWithPin(
        outletId: SeedData.defaultOutletId,
        penggunaId: SeedData.pegawaiRinaId,
        pin: '999999',
      );

      expect(result.isSuccess, isFalse);
      expect(result.pengguna, isNull);
      expect(result.errorMessage, 'PIN salah atau akun tidak aktif');

      final logs = await db.select(db.logAktivitass).get();
      expect(logs, isEmpty);
    });

    test('login dengan PIN benar pada akun nonaktif tetap ditolak', () async {
      final budi = await getBudi();
      await authRepo.updatePinOrStatus(
        actor: budi,
        targetPenggunaId: SeedData.pegawaiRinaId,
        aktif: false,
      );

      final result = await authRepo.loginWithPin(
        outletId: SeedData.defaultOutletId,
        penggunaId: SeedData.pegawaiRinaId,
        pin: '111111',
      );

      expect(result.isSuccess, isFalse);
      expect(result.errorMessage, 'PIN salah atau akun tidak aktif');
    });
  });

  group('verifyOwnerPin', () {
    test('mengembalikan PenggunaRow pemilik jika PIN cocok dengan pemilik aktif', () async {
      final owner = await authRepo.verifyOwnerPin(
        outletId: SeedData.defaultOutletId,
        ownerPin: '123456',
      );

      expect(owner, isNotNull);
      expect(owner!.id, SeedData.pemilikBudiId);
      expect(owner.peran, PeranPengguna.pemilik.kode);
    });

    test('mengembalikan null jika yang dimasukkan adalah PIN pegawai biasa atau PIN salah', () async {
      final fromEmployeePin = await authRepo.verifyOwnerPin(
        outletId: SeedData.defaultOutletId,
        ownerPin: '111111',
      );
      final fromWrongPin = await authRepo.verifyOwnerPin(
        outletId: SeedData.defaultOutletId,
        ownerPin: '000000',
      );

      expect(fromEmployeePin, isNull);
      expect(fromWrongPin, isNull);
    });
  });

  group('createPengguna & updatePinOrStatus', () {
    test('melarang pegawai menambah pengguna baru', () async {
      final rina = await getRina();

      await expectLater(
        () => authRepo.createPengguna(
          actor: rina,
          outletId: SeedData.defaultOutletId,
          nama: 'Siti',
          peran: PeranPengguna.pegawai,
          pin: '333333',
        ),
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            contains('Hanya pemilik yang dapat menambah pengguna'),
          ),
        ),
      );
    });

    test('pemilik dapat menambah pengguna baru beserta outbox dan log_aktivitas', () async {
      final budi = await getBudi();

      final siti = await authRepo.createPengguna(
        actor: budi,
        outletId: SeedData.defaultOutletId,
        nama: '  Siti Aminah  ',
        peran: PeranPengguna.pegawai,
        pin: '334455',
      );

      expect(siti.nama, 'Siti Aminah');
      expect(siti.peran, PeranPengguna.pegawai.kode);
      expect(siti.aktif, isTrue);

      final loginSiti = await authRepo.loginWithPin(
        outletId: SeedData.defaultOutletId,
        penggunaId: siti.id,
        pin: '334455',
      );
      expect(loginSiti.isSuccess, isTrue);

      final outboxRows = await db.select(db.outboxs).get();
      expect(outboxRows, hasLength(1));
      expect(outboxRows.single.tabel, 'pengguna');
      expect(outboxRows.single.op, 'upsert');
      expect(outboxRows.single.recordId, siti.id);

      final tambahLogs = await (db.select(db.logAktivitass)
            ..where((l) => l.aksi.equals('tambah_pengguna')))
          .get();
      expect(tambahLogs, hasLength(1));
      expect(tambahLogs.single.penggunaId, budi.id);
    });

    test('mencegah menonaktifkan satu-satunya pemilik aktif terakhir', () async {
      final budi = await getBudi();

      await expectLater(
        () => authRepo.updatePinOrStatus(
          actor: budi,
          targetPenggunaId: budi.id,
          aktif: false,
        ),
        throwsA(isA<StateError>()),
      );

      // Bila ada pemilik aktif kedua, menonaktifkan pemilik pertama diperbolehkan.
      final pemilikKedua = await authRepo.createPengguna(
        actor: budi,
        outletId: SeedData.defaultOutletId,
        nama: 'Bu Sari',
        peran: PeranPengguna.pemilik,
        pin: '654321',
      );

      await authRepo.updatePinOrStatus(
        actor: pemilikKedua,
        targetPenggunaId: budi.id,
        aktif: false,
      );

      final updatedBudi = await getBudi();
      expect(updatedBudi.aktif, isFalse);
    });

    test('pemilik dapat mengganti PIN pegawai dan PIN baru langsung berlaku', () async {
      final budi = await getBudi();

      await authRepo.updatePinOrStatus(
        actor: budi,
        targetPenggunaId: SeedData.pegawaiRinaId,
        newNama: 'Rina Kasir Utama',
        newPin: '778899',
      );

      final oldLogin = await authRepo.loginWithPin(
        outletId: SeedData.defaultOutletId,
        penggunaId: SeedData.pegawaiRinaId,
        pin: '111111',
      );
      final newLogin = await authRepo.loginWithPin(
        outletId: SeedData.defaultOutletId,
        penggunaId: SeedData.pegawaiRinaId,
        pin: '778899',
      );

      expect(oldLogin.isSuccess, isFalse);
      expect(newLogin.isSuccess, isTrue);
      expect(newLogin.pengguna?.nama, 'Rina Kasir Utama');
    });
  });

  group('Riverpod Providers (database_provider & auth_providers)', () {
    test('currentUserProvider mendukung login, logout, dan currentOutletProvider membaca outlet aktif', () async {
      final container = ProviderContainer(
        overrides: <Override>[
          appDatabaseProvider.overrideWithValue(db),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(currentUserProvider), isNull);

      final outlet = await container.read(currentOutletProvider.future);
      expect(outlet?.id, SeedData.defaultOutletId);

      final failResult = await container
          .read(currentUserProvider.notifier)
          .login(SeedData.pegawaiRinaId, '000000');
      expect(failResult.isSuccess, isFalse);
      expect(container.read(currentUserProvider), isNull);

      final okResult = await container
          .read(currentUserProvider.notifier)
          .login(SeedData.pegawaiRinaId, '111111');
      expect(okResult.isSuccess, isTrue);
      expect(container.read(currentUserProvider)?.id, SeedData.pegawaiRinaId);

      container.read(currentUserProvider.notifier).logout();
      expect(container.read(currentUserProvider), isNull);
    });
  });
}
