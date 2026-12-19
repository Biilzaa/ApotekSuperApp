import 'dart:convert';

import 'package:apotek_app/core/constants/app_constants.dart';
import 'package:apotek_app/core/db/app_database.dart';
import 'package:apotek_app/core/db/seed_data.dart';
import 'package:apotek_app/core/supabase/supabase_config.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('SeedData.ensureInitialData', () {
    test('mengisi data awal secara lengkap dan idempoten saat dipanggil ulang', () async {
      await SeedData.ensureInitialData(db);
      await SeedData.ensureInitialData(db);

      final outlets = await db.select(db.outlets).get();
      expect(outlets, hasLength(1));
      expect(outlets.single.id, SeedData.defaultOutletId);
      expect(outlets.single.nama, AppConstants.defaultOutletName);

      final penggunas = await db.select(db.penggunas).get();
      expect(penggunas, hasLength(3));

      final budi = penggunas.firstWhere((u) => u.id == SeedData.pemilikBudiId);
      final expectedBudiHash = sha256
          .convert(
            utf8.encode(
              'apotek_pin_v1:${SeedData.defaultOutletId}:${SeedData.pemilikBudiId}:123456',
            ),
          )
          .toString();
      expect(budi.nama, 'Pak Budi');
      expect(budi.peran, PeranPengguna.pemilik.kode);
      expect(budi.pinHash, expectedBudiHash);
      expect(budi.aktif, isTrue);

      final rina = penggunas.firstWhere((u) => u.id == SeedData.pegawaiRinaId);
      final expectedRinaHash = sha256
          .convert(
            utf8.encode(
              'apotek_pin_v1:${SeedData.defaultOutletId}:${SeedData.pegawaiRinaId}:111111',
            ),
          )
          .toString();
      expect(rina.peran, PeranPengguna.pegawai.kode);
      expect(rina.pinHash, expectedRinaHash);

      final dodi = penggunas.firstWhere((u) => u.id == SeedData.pegawaiDodiId);
      final expectedDodiHash = sha256
          .convert(
            utf8.encode(
              'apotek_pin_v1:${SeedData.defaultOutletId}:${SeedData.pegawaiDodiId}:222222',
            ),
          )
          .toString();
      expect(dodi.peran, PeranPengguna.pegawai.kode);
      expect(dodi.pinHash, expectedDodiHash);

      final pengaturans = await db.select(db.pengaturans).get();
      expect(pengaturans, hasLength(1));
      expect(pengaturans.single.modalLaciDefault, AppConstants.defaultModalLaciRupiah);
      expect(pengaturans.single.batasDiskonPersen, AppConstants.defaultBatasDiskonPersen);
      expect(pengaturans.single.peringatanEdBulanJson, '[6,3]');
      expect(pengaturans.single.wajibFotoResep, isFalse);
      final marginMap = jsonDecode(pengaturans.single.marginPerGolonganJson) as Map<String, dynamic>;
      expect(marginMap['bebas'], 15);
      expect(marginMap['keras'], 20);
      expect(marginMap['suplemen'], 25);

      final suppliers = await db.select(db.suppliers).get();
      expect(suppliers, hasLength(3));
      expect(
        suppliers.map((s) => s.terminHari).toSet(),
        containsAll(<int>[14, 30]),
      );

      final produks = await db.select(db.produks).get();
      expect(produks, hasLength(6));
      final amox = produks.firstWhere((p) => p.barcode == '8999999001025');
      expect(amox.golongan, GolonganObat.keras.kode);
      expect(amox.wajibResep, isTrue);

      final vitC = produks.firstWhere((p) => p.barcode == '8999999001032');
      expect(vitC.isiPerBox, 3);

      final kasa = produks.firstWhere((p) => p.nama.contains('Kasa Steril'));
      expect(kasa.barcode, isNull);
    });
  });

  group('writeWithOutbox & watchPendingOutboxCount', () {
    test('menyimpan data, outbox, dan log aktivitas secara atomik', () async {
      await SeedData.ensureInitialData(db);
      final now = DateTime.utc(2026, 12, 16, 10);
      const supplierId = '11111111-1111-4111-8111-111111111111';

      final countFuture = expectLater(
        db.watchPendingOutboxCount(SeedData.defaultOutletId),
        emitsInOrder(<int>[0, 1, 0]),
      );

      // Beri kesempatan stream mengeluarkan nilai awal 0.
      await Future<void>.delayed(const Duration(milliseconds: 20));

      final insertedId = await db.writeWithOutbox<String>(
        outletId: SeedData.defaultOutletId,
        tabel: 'suppliers',
        recordId: supplierId,
        op: 'upsert',
        payload: <String, dynamic>{
          'id': supplierId,
          'nama': 'PT Kimia Farma Trading',
          'terminHari': 30,
        },
        penggunaId: SeedData.pemilikBudiId,
        logAksi: 'tambah_supplier',
        sebelum: null,
        action: () async {
          await db.into(db.suppliers).insert(
                SuppliersCompanion.insert(
                  id: supplierId,
                  outletId: SeedData.defaultOutletId,
                  nama: 'PT Kimia Farma Trading',
                  terminHari: const Value(30),
                  createdBy: const Value(SeedData.pemilikBudiId),
                  createdAt: now,
                  updatedAt: now,
                ),
              );
          return supplierId;
        },
      );

      expect(insertedId, supplierId);

      final outboxRows = await db.select(db.outboxs).get();
      expect(outboxRows, hasLength(1));
      expect(outboxRows.single.tabel, 'suppliers');
      expect(outboxRows.single.recordId, supplierId);
      expect(outboxRows.single.op, 'upsert');
      expect(outboxRows.single.status, 'menunggu');
      expect(outboxRows.single.percobaan, 0);
      expect(outboxRows.single.syncedAt, isNull);

      final logs = await db.select(db.logAktivitass).get();
      expect(logs, hasLength(1));
      expect(logs.single.penggunaId, SeedData.pemilikBudiId);
      expect(logs.single.aksi, 'tambah_supplier');
      expect(logs.single.refId, supplierId);
      expect(logs.single.sebelumJson, isNull);
      expect(logs.single.sesudahJson, contains('PT Kimia Farma Trading'));

      // Tandai outbox tersinkron untuk memastikan stream turun kembali ke 0.
      await (db.update(db.outboxs)..where((o) => o.id.equals(outboxRows.single.id))).write(
        OutboxsCompanion(
          status: const Value('tersinkron'),
          syncedAt: Value(now.add(const Duration(minutes: 1))),
        ),
      );

      await countFuture;
    });

    test('rollback penuh (data, outbox, log) bila action melempar error', () async {
      await SeedData.ensureInitialData(db);
      final initialSuppliers = await db.select(db.suppliers).get();
      final now = DateTime.utc(2026, 12, 16, 11);
      const failingId = '22222222-2222-4222-8222-222222222222';

      await expectLater(
        () => db.writeWithOutbox<void>(
          outletId: SeedData.defaultOutletId,
          tabel: 'suppliers',
          recordId: failingId,
          op: 'upsert',
          payload: <String, dynamic>{'id': failingId, 'nama': 'Gagal Simpan'},
          penggunaId: SeedData.pemilikBudiId,
          logAksi: 'tambah_supplier_gagal',
          action: () async {
            await db.into(db.suppliers).insert(
                  SuppliersCompanion.insert(
                    id: failingId,
                    outletId: SeedData.defaultOutletId,
                    nama: 'Gagal Simpan',
                    createdAt: now,
                    updatedAt: now,
                  ),
                );
            throw StateError('Simulasi kegagalan di tengah transaksi');
          },
        ),
        throwsA(isA<StateError>()),
      );

      final afterSuppliers = await db.select(db.suppliers).get();
      final outboxRows = await db.select(db.outboxs).get();
      final logRows = await db.select(db.logAktivitass).get();

      expect(afterSuppliers, hasLength(initialSuppliers.length));
      expect(outboxRows, isEmpty);
      expect(logRows, isEmpty);
    });
  });

  group('Append-only trigger pada mutasi_stoks & Foreign Keys', () {
    test('mengizinkan INSERT tetapi menolak keras UPDATE dan DELETE pada mutasi_stoks', () async {
      await SeedData.ensureInitialData(db);
      final produk = (await db.select(db.produks).get()).first;
      final now = DateTime.utc(2026, 12, 16, 12);
      const batchId = '33333333-3333-4333-8333-333333333333';
      const mutasiId = '44444444-4444-4444-8444-444444444444';

      await db.into(db.batchs).insert(
            BatchsCompanion.insert(
              id: batchId,
              outletId: SeedData.defaultOutletId,
              produkId: produk.id,
              noBatch: 'BATCH-2026-A',
              tglEd: DateTime.utc(2028, 6, 30),
              hargaBeliPerSatuan: 4000,
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.mutasiStoks).insert(
            MutasiStoksCompanion.insert(
              id: mutasiId,
              outletId: SeedData.defaultOutletId,
              batchId: batchId,
              produkId: produk.id,
              jenis: JenisMutasiStok.terima.kode,
              qty: 50,
              createdBy: const Value(SeedData.pemilikBudiId),
              createdAt: now,
              updatedAt: now,
            ),
          );

      // Percobaan UPDATE harus ditolak oleh trigger SQLite.
      await expectLater(
        () => (db.update(db.mutasiStoks)..where((m) => m.id.equals(mutasiId))).write(
          const MutasiStoksCompanion(qty: Value(999)),
        ),
        throwsA(
          isA<SqliteException>().having(
            (e) => e.message,
            'message',
            contains('mutasi_stoks bersifat append-only'),
          ),
        ),
      );

      // Percobaan DELETE harus ditolak oleh trigger SQLite.
      await expectLater(
        () => (db.delete(db.mutasiStoks)..where((m) => m.id.equals(mutasiId))).go(),
        throwsA(
          isA<SqliteException>().having(
            (e) => e.message,
            'message',
            contains('mutasi_stoks bersifat append-only'),
          ),
        ),
      );

      final remaining = await db.select(db.mutasiStoks).get();
      expect(remaining, hasLength(1));
      expect(remaining.single.qty, 50);
    });

    test('PRAGMA foreign_keys menolak mutasi_stoks dengan batchId tidak valid', () async {
      await SeedData.ensureInitialData(db);
      final produk = (await db.select(db.produks).get()).first;
      final now = DateTime.utc(2026, 12, 16, 12);

      await expectLater(
        () => db.into(db.mutasiStoks).insert(
              MutasiStoksCompanion.insert(
                id: '55555555-5555-4555-8555-555555555555',
                outletId: SeedData.defaultOutletId,
                batchId: '99999999-9999-4999-8999-999999999999',
                produkId: produk.id,
                jenis: JenisMutasiStok.terima.kode,
                qty: 10,
                createdAt: now,
                updatedAt: now,
              ),
            ),
        throwsA(isA<SqliteException>()),
      );
    });
  });

  group('Partial unique index barcode aktif pada produks', () {
    test('menolak duplikat barcode aktif, mengizinkan setelah soft-delete, dan mengizinkan barcode null ganda', () async {
      await SeedData.ensureInitialData(db);
      final now = DateTime.utc(2026, 12, 16, 13);

      // 1. Duplikat barcode aktif Paracetamol (8999999001018) di outlet yang sama harus gagal.
      await expectLater(
        () => db.into(db.produks).insert(
              ProduksCompanion.insert(
                id: '66666666-6666-4666-8666-666666666661',
                outletId: SeedData.defaultOutletId,
                barcode: const Value('8999999001018'),
                nama: 'Paracetamol Duplikat',
                golongan: GolonganObat.bebas.kode,
                hargaJual: 6000,
                createdAt: now,
                updatedAt: now,
              ),
            ),
        throwsA(isA<SqliteException>()),
      );

      // 2. Soft-delete produk lama lalu insert kembali dengan barcode yang sama harus berhasil.
      await (db.update(db.produks)..where((p) => p.barcode.equals('8999999001018'))).write(
        ProduksCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
        ),
      );

      await db.into(db.produks).insert(
            ProduksCompanion.insert(
              id: '66666666-6666-4666-8666-666666666662',
              outletId: SeedData.defaultOutletId,
              barcode: const Value('8999999001018'),
              nama: 'Paracetamol 500 mg Baru',
              golongan: GolonganObat.bebas.kode,
              hargaJual: 6500,
              createdAt: now,
              updatedAt: now,
            ),
          );

      // 3. Lebih dari satu produk aktif tanpa barcode (barcode = null) harus berhasil.
      await db.into(db.produks).insert(
            ProduksCompanion.insert(
              id: '66666666-6666-4666-8666-666666666663',
              outletId: SeedData.defaultOutletId,
              barcode: const Value(null),
              nama: 'Kapas Pembalut 50g Tanpa Barcode',
              golongan: GolonganObat.alkes.kode,
              hargaJual: 8500,
              createdAt: now,
              updatedAt: now,
            ),
          );

      final nullBarcodeProduks = await (db.select(db.produks)
            ..where((p) => p.barcode.isNull() & p.deletedAt.isNull()))
          .get();
      expect(nullBarcodeProduks.length, greaterThanOrEqualTo(2));
    });
  });

  group('SupabaseConfig', () {
    test('berjalan aman dalam mode offline murni saat env belum dikonfigurasi', () async {
      expect(SupabaseConfig.isConfigured, isFalse);
      final initialized = await SupabaseConfig.initIfConfigured();
      expect(initialized, isFalse);
    });
  });
}
