import 'package:apotek_app/core/constants/app_constants.dart';
import 'package:apotek_app/core/db/app_database.dart';
import 'package:apotek_app/core/db/seed_data.dart';
import 'package:apotek_app/core/providers/database_provider.dart';
import 'package:apotek_app/features/auth/data/auth_repository.dart';
import 'package:apotek_app/features/produk/data/produk_repository.dart';
import 'package:apotek_app/features/produk/data/supplier_repository.dart';
import 'package:apotek_app/features/produk/providers/produk_providers.dart';
import 'package:apotek_app/features/produk/providers/supplier_providers.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late AuthRepository authRepo;
  late ProdukRepository produkRepo;
  late SupplierRepository supplierRepo;
  late PenggunaRow pemilikBudi;
  late PenggunaRow pegawaiRina;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureInitialData(db);
    authRepo = AuthRepository(db);
    produkRepo = ProdukRepository(db, authRepo);
    supplierRepo = SupplierRepository(db, authRepo);

    pemilikBudi = await (db.select(db.penggunas)
          ..where((u) => u.id.equals(SeedData.pemilikBudiId)))
        .getSingle();
    pegawaiRina = await (db.select(db.penggunas)
          ..where((u) => u.id.equals(SeedData.pegawaiRinaId)))
        .getSingle();
  });

  tearDown(() async {
    await db.close();
  });

  group('ProdukRepository - tambah, harga otomatis, barcode, & filter', () {
    test('createProduk menghitung harga jual otomatis sesuai margin golongan dan mencatat outbox', () async {
      // Obat keras default margin 20%: 10.000 * 1.20 = 12.000 -> bulatkan 500 = 12.000
      final cefixime = await produkRepo.createProduk(
        outletId: SeedData.defaultOutletId,
        actor: pegawaiRina,
        barcode: '  8991002003004  ',
        nama: '  Cefixime 100 mg  ',
        golongan: GolonganObat.keras,
        kategori: 'Antibiotik',
        isiPerBox: 3,
        stokMinimum: 6,
        hargaBeliTerakhir: 10000,
        rak: 'K-02',
      );

      expect(cefixime.nama, 'Cefixime 100 mg');
      expect(cefixime.barcode, '8991002003004');
      expect(cefixime.hargaJual, 12000);
      expect(cefixime.wajibResep, isTrue);

      final outboxRows = await (db.select(db.outboxs)
            ..where((o) => o.recordId.equals(cefixime.id)))
          .get();
      expect(outboxRows, hasLength(1));
      expect(outboxRows.single.tabel, 'produk');
      expect(outboxRows.single.op, 'upsert');

      final logRows = await (db.select(db.logAktivitass)
            ..where((l) => l.refId.equals(cefixime.id)))
          .get();
      expect(logRows, hasLength(1));
      expect(logRows.single.aksi, 'tambah_produk');
    });

    test('createProduk menormalisasi barcode string kosong menjadi null', () async {
      final kapas = await produkRepo.createProduk(
        outletId: SeedData.defaultOutletId,
        actor: pegawaiRina,
        barcode: '   ',
        nama: 'Kapas Pembalut 100g',
        golongan: GolonganObat.alkes,
        hargaJualManual: 11500,
      );

      expect(kapas.barcode, isNull);
      expect(kapas.hargaJual, 11500);
    });

    test('menolak barcode duplikat aktif dengan pesan Bahasa Indonesia jelas', () async {
      // Barcode 8999999001018 sudah dipakai oleh Paracetamol 500 mg di SeedData
      await expectLater(
        () => produkRepo.createProduk(
          outletId: SeedData.defaultOutletId,
          actor: pegawaiRina,
          barcode: '8999999001018',
          nama: 'Obat Salah Tempel Barcode',
          golongan: GolonganObat.bebas,
          hargaJualManual: 5000,
        ),
        throwsA(
          isA<ArgumentError>().having(
            (e) => e.toString(),
            'message',
            allOf(
              contains('8999999001018'),
              contains('Paracetamol 500 mg'),
            ),
          ),
        ),
      );
    });

    test('mengizinkan pemakaian ulang barcode setelah produk lama di-soft-delete pemilik', () async {
      final outcome = await produkRepo.deleteProduk(
        id: SeedData.produkParacetamolId,
        actor: pemilikBudi,
        alasan: 'Ganti SKU kemasan baru',
      );
      expect(outcome.status, DeleteMasterStatus.deletedImmediately);

      final pengganti = await produkRepo.createProduk(
        outletId: SeedData.defaultOutletId,
        actor: pemilikBudi,
        barcode: '8999999001018',
        nama: 'Paracetamol 500 mg Kaplet Baru',
        golongan: GolonganObat.bebas,
        hargaBeliTerakhir: 4500,
      );

      expect(pengganti.barcode, '8999999001018');
      final found = await produkRepo.findByBarcode(
        outletId: SeedData.defaultOutletId,
        barcode: '8999999001018',
      );
      expect(found?.id, pengganti.id);
    });

    test('generateUniqueInternalBarcode menghasilkan kode APT-YYMMDD-NNNN yang belum terpakai', () async {
      final code1 = await produkRepo.generateUniqueInternalBarcode(
        SeedData.defaultOutletId,
      );
      expect(code1, matches(RegExp(r'^APT-\d{6}-\d{4}$')));

      await produkRepo.createProduk(
        outletId: SeedData.defaultOutletId,
        actor: pegawaiRina,
        barcode: code1,
        nama: 'Salep Racik Internal 1',
        golongan: GolonganObat.bebas,
        hargaJualManual: 8000,
      );

      final code2 = await produkRepo.generateUniqueInternalBarcode(
        SeedData.defaultOutletId,
      );
      expect(code2, matches(RegExp(r'^APT-\d{6}-\d{4}$')));
      expect(code2, isNot(equals(code1)));
    });

    test('updateProduk menandai perluCekHarga saat harga beli naik tetapi harga jual belum diubah dan resetPerluCekHarga false', () async {
      final updated = await produkRepo.updateProduk(
        id: SeedData.produkParacetamolId,
        actor: pegawaiRina,
        barcode: '8999999001018',
        nama: 'Paracetamol 500 mg',
        golongan: GolonganObat.bebas,
        kategori: 'Analgesik & Antipiretik',
        isiPerBox: 10,
        stokMinimum: 20,
        hargaBeliTerakhir: 4900, // naik dari 4300
        hargaJual: 5000, // tetap 5000
        rak: 'A-01',
        resetPerluCekHarga: false,
      );

      expect(updated.perluCekHarga, isTrue);

      final reviewed = await produkRepo.updateProduk(
        id: SeedData.produkParacetamolId,
        actor: pemilikBudi,
        barcode: '8999999001018',
        nama: 'Paracetamol 500 mg',
        golongan: GolonganObat.bebas,
        kategori: 'Analgesik & Antipiretik',
        isiPerBox: 10,
        stokMinimum: 20,
        hargaBeliTerakhir: 4900,
        hargaJual: 5500,
        rak: 'A-01',
        resetPerluCekHarga: true,
      );

      expect(reviewed.perluCekHarga, isFalse);
      expect(reviewed.hargaJual, 5500);
    });

    test('watchProduks memfilter berdasarkan query, golongan, wajibResep, dan tanpaBarcode', () async {
      final byRak = await produkRepo
          .watchProduks(
            outletId: SeedData.defaultOutletId,
            query: 'k-01',
          )
          .first;
      expect(byRak, hasLength(1));
      expect(byRak.single.id, SeedData.produkAmoxicillinId);

      final wajibResep = await produkRepo
          .watchProduks(
            outletId: SeedData.defaultOutletId,
            onlyWajibResep: true,
          )
          .first;
      expect(wajibResep.map((p) => p.id), contains(SeedData.produkAmoxicillinId));

      final tanpaBarcode = await produkRepo
          .watchProduks(
            outletId: SeedData.defaultOutletId,
            onlyTanpaBarcode: true,
          )
          .first;
      expect(tanpaBarcode, hasLength(1));
      expect(tanpaBarcode.single.id, SeedData.produkKasaSterilId);
    });
  });

  group('Persetujuan Hapus Master (Produk & Supplier)', () {
    test('hapus produk oleh pegawai tanpa ownerPin membuat persetujuan menunggu dan produk tetap aktif', () async {
      final outcome = await produkRepo.deleteProduk(
        id: SeedData.produkVitaminCId,
        actor: pegawaiRina,
        alasan: 'Barang sudah tidak diproduksi pabrik',
      );

      expect(outcome.status, DeleteMasterStatus.pendingOwnerApproval);
      expect(outcome.persetujuanId, isNotEmpty);

      // Produk belum boleh terhapus
      final vitC = await (db.select(db.produks)
            ..where((p) => p.id.equals(SeedData.produkVitaminCId)))
          .getSingle();
      expect(vitC.deletedAt, isNull);

      // Baris persetujuan tercatat menunggu
      final persetujuan = await (db.select(db.persetujuans)
            ..where((p) => p.id.equals(outcome.persetujuanId)))
          .getSingle();
      expect(persetujuan.jenis, JenisPersetujuan.hapusMaster.kode);
      expect(persetujuan.tabelTarget, 'produk');
      expect(persetujuan.refId, SeedData.produkVitaminCId);
      expect(persetujuan.dimintaOleh, pegawaiRina.id);
      expect(persetujuan.status, StatusPersetujuan.menunggu.kode);
      expect(persetujuan.diputusOleh, isNull);

      // Log minta_hapus_produk tercatat
      final logs = await (db.select(db.logAktivitass)
            ..where((l) => l.aksi.equals('minta_hapus_produk')))
          .get();
      expect(logs, hasLength(1));
    });

    test('hapus produk oleh pegawai dengan ownerPin salah melempar ArgumentError dan tidak menghapus data', () async {
      await expectLater(
        () => produkRepo.deleteProduk(
          id: SeedData.produkVitaminCId,
          actor: pegawaiRina,
          ownerPin: '999999',
          alasan: 'Tes PIN salah',
        ),
        throwsA(
          isA<ArgumentError>().having(
            (e) => e.toString(),
            'message',
            contains('PIN Pemilik tidak sesuai'),
          ),
        ),
      );

      final vitC = await (db.select(db.produks)
            ..where((p) => p.id.equals(SeedData.produkVitaminCId)))
          .getSingle();
      expect(vitC.deletedAt, isNull);
    });

    test('hapus produk oleh pegawai dengan ownerPin valid langsung soft-delete + persetujuan disetujui metode pin', () async {
      final outcome = await produkRepo.deleteProduk(
        id: SeedData.produkCetirizineId,
        actor: pegawaiRina,
        ownerPin: '123456',
        alasan: 'Duplikat master obat',
      );

      expect(outcome.status, DeleteMasterStatus.deletedImmediately);

      final cetirizine = await (db.select(db.produks)
            ..where((p) => p.id.equals(SeedData.produkCetirizineId)))
          .getSingle();
      expect(cetirizine.deletedAt, isNotNull);

      final persetujuan = await (db.select(db.persetujuans)
            ..where((p) => p.id.equals(outcome.persetujuanId)))
          .getSingle();
      expect(persetujuan.status, StatusPersetujuan.disetujui.kode);
      expect(persetujuan.diputusOleh, pemilikBudi.id);
      expect(persetujuan.diputusPada, isNotNull);
      expect(persetujuan.metode, 'pin');

      final softDeleteOutbox = await (db.select(db.outboxs)
            ..where(
              (o) =>
                  o.tabel.equals('produk') &
                  o.recordId.equals(SeedData.produkCetirizineId) &
                  o.op.equals('soft_delete'),
            ))
          .get();
      expect(softDeleteOutbox, hasLength(1));
    });

    test('SupplierRepository CRUD dan hapus supplier oleh pegawai vs pemilik bekerja sesuai aturan persetujuan', () async {
      final kf = await supplierRepo.createSupplier(
        outletId: SeedData.defaultOutletId,
        actor: pegawaiRina,
        nama: '  PT Kimia Farma Trading & Distribution  ',
        noWa: '628119998887',
        terminHari: 21,
        alamat: 'Jl. Budi Utomo No. 1, Jakarta',
        catatan: 'PBF resmi BUMN',
      );
      expect(kf.nama, 'PT Kimia Farma Trading & Distribution');
      expect(kf.terminHari, 21);

      final updatedKf = await supplierRepo.updateSupplier(
        id: kf.id,
        actor: pegawaiRina,
        nama: 'PT Kimia Farma Trading',
        noWa: '628119998887',
        terminHari: 30,
        alamat: 'Jl. Budi Utomo No. 1, Jakarta Pusat',
        catatan: 'Termin diperpanjang 30 hari',
      );
      expect(updatedKf.nama, 'PT Kimia Farma Trading');
      expect(updatedKf.terminHari, 30);

      final searched = await supplierRepo
          .watchSuppliers(
            outletId: SeedData.defaultOutletId,
            query: '628119998887',
          )
          .first;
      expect(searched, hasLength(1));
      expect(searched.single.id, kf.id);

      // Pegawai hapus tanpa PIN pemilik -> menunggu persetujuan
      final pendingOutcome = await supplierRepo.deleteSupplier(
        id: kf.id,
        actor: pegawaiRina,
        alasan: 'Pindah cabang distribusi',
      );
      expect(pendingOutcome.status, DeleteMasterStatus.pendingOwnerApproval);

      final stillActive = await (db.select(db.suppliers)
            ..where((s) => s.id.equals(kf.id)))
          .getSingle();
      expect(stillActive.deletedAt, isNull);

      // Pemilik hapus langsung -> soft-delete + persetujuan disetujui metode pin
      final approvedOutcome = await supplierRepo.deleteSupplier(
        id: kf.id,
        actor: pemilikBudi,
        alasan: 'Disetujui tutup akun PBF lama',
      );
      expect(approvedOutcome.status, DeleteMasterStatus.deletedImmediately);

      final softDeleted = await (db.select(db.suppliers)
            ..where((s) => s.id.equals(kf.id)))
          .getSingle();
      expect(softDeleted.deletedAt, isNotNull);
    });
  });

  group('Riverpod Providers (produk_providers & supplier_providers)', () {
    test('memantau filter produk, filter supplier, dan pendingPersetujuanCountProvider secara reaktif', () async {
      final container = ProviderContainer(
        overrides: <Override>[
          appDatabaseProvider.overrideWithValue(db),
        ],
      );
      addTearDown(container.dispose);

      final allProduks = await container.read(allActiveProduksProvider.future);
      expect(allProduks, hasLength(6));

      container
          .read(produkFilterProvider.notifier)
          .setQuickFilter(ProdukQuickFilter.tanpaBarcode);
      final filteredProduks =
          await container.read(filteredProduksProvider.future);
      expect(filteredProduks, hasLength(1));
      expect(filteredProduks.single.id, SeedData.produkKasaSterilId);

      container.read(supplierSearchQueryProvider.notifier).state = 'Enseval';
      final filteredSuppliers =
          await container.read(filteredSuppliersProvider.future);
      expect(filteredSuppliers, hasLength(1));
      expect(filteredSuppliers.single.id, SeedData.supplierEnsevalId);

      expect(await container.read(pendingPersetujuanCountProvider.future), 0);

      await container.read(produkRepositoryProvider).deleteProduk(
            id: SeedData.produkAntasidaId,
            actor: pegawaiRina,
            alasan: 'Uji badge persetujuan menunggu',
          );

      // Beri kesempatan stream drift memancarkan perubahan terbaru
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(await container.read(pendingPersetujuanCountProvider.future), 1);
    });
  });
}
