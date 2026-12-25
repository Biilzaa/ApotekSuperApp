import 'package:apotek_app/app/theme/app_theme.dart';
import 'package:apotek_app/core/constants/app_constants.dart';
import 'package:apotek_app/core/db/app_database.dart';
import 'package:apotek_app/core/db/seed_data.dart';
import 'package:apotek_app/core/providers/database_provider.dart';
import 'package:apotek_app/core/supabase/sync_service.dart';
import 'package:apotek_app/features/kas/data/kas_repository.dart';
import 'package:apotek_app/features/kas/presentation/kas_screen.dart';
import 'package:apotek_app/features/kasir/data/kasir_repository.dart';
import 'package:apotek_app/features/pembelian/data/pembelian_repository.dart';
import 'package:apotek_app/features/persetujuan/data/persetujuan_repository.dart';
import 'package:apotek_app/features/persetujuan/presentation/persetujuan_screen.dart';
import 'package:apotek_app/features/stok/data/stok_repository.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  late AppDatabase db;
  late KasRepository kasRepo;
  late KasirRepository kasirRepo;
  late StokRepository stokRepo;
  late PembelianRepository beliRepo;
  late PersetujuanRepository izinRepo;
  late PenggunaRow pemilik;
  late PenggunaRow rina;
  late PenggunaRow dodi;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureInitialData(db);
    kasRepo = KasRepository(db);
    kasirRepo = KasirRepository(db);
    stokRepo = StokRepository(db);
    beliRepo = PembelianRepository(db);
    izinRepo = PersetujuanRepository(db);
    final users = await db.select(db.penggunas).get();
    pemilik = users.firstWhere((u) => u.id == SeedData.pemilikBudiId);
    rina = users.firstWhere((u) => u.id == SeedData.pegawaiRinaId);
    dodi = users.firstWhere((u) => u.id == SeedData.pegawaiDodiId);
  });

  tearDown(() async {
    await db.close();
  });

  test('Alur Minggu 5: Buka Shift -> Penjualan Tunai vs QRIS -> Pengeluaran Laci & Prive -> Wajib Keterangan Selisih > Rp5.000 -> Serah Terima', () async {
    final shift = await kasRepo.bukaShift(
      outletId: SeedData.defaultOutletId,
      actor: rina,
      modalAwal: 300000,
    );

    // Tolak buka shift ganda sebelum ditutup
    await expectLater(
      () => kasRepo.bukaShift(
        outletId: SeedData.defaultOutletId,
        actor: dodi,
      ),
      throwsA(isA<StateError>()),
    );

    await stokRepo.tambahBatchStokAwal(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      produkId: SeedData.produkParacetamolId,
      noBatch: 'PCM-KAS',
      tglEd: DateTime.utc(2028, 7, 1),
      qtyBox: 3,
      hargaBeliPerSatuan: 4300,
    );

    // Penjualan Tunai Rp25.000 (masuk laci) & Penjualan QRIS Rp15.000 (masuk rekening)
    await kasirRepo.prosesPenjualan(
      outletId: SeedData.defaultOutletId,
      actor: rina,
      shiftId: shift.id,
      items: const <KasirCartLineInput>[
        KasirCartLineInput(produkId: SeedData.produkParacetamolId, qtyStrip: 5),
      ],
      metode: MetodePembayaran.tunai,
      dibayarRupiah: 25000,
    );
    await kasirRepo.prosesPenjualan(
      outletId: SeedData.defaultOutletId,
      actor: rina,
      shiftId: shift.id,
      items: const <KasirCartLineInput>[
        KasirCartLineInput(produkId: SeedData.produkParacetamolId, qtyStrip: 3),
      ],
      metode: MetodePembayaran.qris,
      dibayarRupiah: 15000,
    );

    // Pengeluaran plastik klip Rp10.000 dari laci + Prive Pemilik Rp100.000 dari rekening
    await kasRepo.catatPengeluaran(
      outletId: SeedData.defaultOutletId,
      actor: rina,
      kategori: KategoriPengeluaran.atk,
      jumlah: 10000,
      sumber: SumberKas.laci,
      keterangan: 'Plastik klip obat',
    );
    await kasRepo.catatPengeluaran(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      kategori: KategoriPengeluaran.prive,
      jumlah: 100000,
      sumber: SumberKas.rekening,
      keterangan: 'Prive Pak Budi',
    );

    // Kas seharusnya di laci = 300.000 + 25.000 - 10.000 = 315.000
    // Bila kasFisik = 305.000 (selisih -10.000 > Rp5.000) tanpa keterangan -> wajib ditolak!
    await expectLater(
      () => kasRepo.tutupShift(
        outletId: SeedData.defaultOutletId,
        actor: rina,
        shiftId: shift.id,
        kasFisik: 305000,
      ),
      throwsA(isA<ArgumentError>()),
    );

    // Dengan keterangan jelas -> tutup shift berhasil
    final rekon = await kasRepo.tutupShift(
      outletId: SeedData.defaultOutletId,
      actor: rina,
      shiftId: shift.id,
      kasFisik: 305000,
      keterangan: 'Uang pecahan Rp10.000 terselip di map resep',
    );
    expect(rekon.kasSeharusnya, 315000);
    expect(rekon.selisih, -10000);

    // Konfirmasi serah terima oleh Dodi (shift berikutnya)
    await kasRepo.konfirmasiSerahTerima(
      outletId: SeedData.defaultOutletId,
      penerimaActor: dodi,
      shiftId: shift.id,
    );
    final riwayat = await kasRepo.watchShifts(SeedData.defaultOutletId).first;
    expect(riwayat.first.diterimaOlehNama, 'Dodi');
  });

  test('PersetujuanRepository terpadu memutus PO, Batal Struk, Diskon Kasir, serta Log Aktivitas & SyncOutboxService berjalan aman offline', () async {
    // Pegawai ajukan PO & izin diskon kasir
    final po = await beliRepo.buatPurchaseOrder(
      outletId: SeedData.defaultOutletId,
      actor: rina,
      supplierId: SeedData.supplierBspId,
      items: const <PoDraftItemInput>[
        PoDraftItemInput(produkId: SeedData.produkVitaminCId, qtyBox: 3),
      ],
    );
    final tiketDiskon = await kasirRepo.ajukanPersetujuanKasir(
      outletId: SeedData.defaultOutletId,
      actor: rina,
      jenis: JenisPersetujuan.diskonLebih,
      data: const <String, dynamic>{'diskon_persen': 12, 'total': 44000},
      alasan: 'Pelanggan lansia langganan',
    );

    final pending = await izinRepo
        .watchPersetujuans(outletId: SeedData.defaultOutletId, onlyMenunggu: true)
        .first;
    expect(pending, hasLength(2));

    for (final p in pending) {
      await izinRepo.putuskan(
        outletId: SeedData.defaultOutletId,
        ownerActor: pemilik,
        item: p.row,
        setujui: true,
      );
    }

    final poRow = await (db.select(db.purchaseOrders)
          ..where((t) => t.id.equals(po.id)))
        .getSingle();
    expect(poRow.status, StatusPurchaseOrder.disetujui.kode);

    final tiketRow = await (db.select(db.persetujuans)
          ..where((t) => t.id.equals(tiketDiskon.id)))
        .getSingle();
    expect(tiketRow.status, StatusPersetujuan.disetujui.kode);

    final logs = await izinRepo
        .watchLogAktivitas(outletId: SeedData.defaultOutletId)
        .first;
    expect(logs, isNotEmpty);

    final syncRes = await SyncOutboxService(db).pushPendingOutbox(
      outletId: SeedData.defaultOutletId,
    );
    expect(syncRes.modeOfflineMurni, isTrue);
    expect(syncRes.sisaMenunggu, greaterThan(0));
  });

  testWidgets('KasScreen & PersetujuanScreen tampil bersih tanpa overflow di Tablet dan HP', (tester) async {
    for (final size in const <Size>[Size(1280, 840), Size(390, 844)]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(
        ProviderScope(
          overrides: <Override>[appDatabaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            theme: AppTheme.lightTheme(),
            home: const Scaffold(body: KasScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Kas Shift, Pengeluaran & Prive Pemilik'), findsOneWidget);

      await tester.pumpWidget(
        ProviderScope(
          overrides: <Override>[appDatabaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            theme: AppTheme.lightTheme(),
            home: const Scaffold(body: PersetujuanScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Persetujuan Pemilik & Log Aktivitas'), findsOneWidget);
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
