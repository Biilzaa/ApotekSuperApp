import 'package:apotek_app/app/theme/app_theme.dart';
import 'package:apotek_app/core/constants/app_constants.dart';
import 'package:apotek_app/core/db/app_database.dart';
import 'package:apotek_app/core/db/seed_data.dart';
import 'package:apotek_app/core/providers/database_provider.dart';
import 'package:apotek_app/features/kasir/data/kasir_repository.dart';
import 'package:apotek_app/features/kasir/presentation/kasir_screen.dart';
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
  late StokRepository stokRepo;
  late KasirRepository kasirRepo;
  late PenggunaRow pemilik;
  late PenggunaRow pegawai;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureInitialData(db);
    stokRepo = StokRepository(db);
    kasirRepo = KasirRepository(db);
    final users = await db.select(db.penggunas).get();
    pemilik = users.firstWhere((u) => u.id == SeedData.pemilikBudiId);
    pegawai = users.firstWhere((u) => u.id == SeedData.pegawaiRinaId);
  });

  tearDown(() async {
    await db.close();
  });

  test('Alur Minggu 4: FEFO lintas batch + HPP akurat, blokir ED, wajib resep Obat Keras, kontrol diskon > 5% via PIN Pemilik, struk 58mm, dan batal transaksi pembalik', () async {
    final now = DateTime.utc(2026, 12, 25, 10);
    final shift = await kasirRepo.bukaShiftCepat(
      outletId: SeedData.defaultOutletId,
      actor: pegawai,
    );
    expect(shift.modalAwal, AppConstants.defaultModalLaciRupiah);

    // Tambah 2 batch Paracetamol: NEAR (6 strip @4100) & FAR (20 strip @4500)
    final bNear = await stokRepo.tambahBatchStokAwal(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      produkId: SeedData.produkParacetamolId,
      noBatch: 'PCM-NEAR',
      tglEd: DateTime.utc(2027, 4, 1),
      qtyStrip: 6,
      hargaBeliPerSatuan: 4100,
    );
    final bFar = await stokRepo.tambahBatchStokAwal(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      produkId: SeedData.produkParacetamolId,
      noBatch: 'PCM-FAR',
      tglEd: DateTime.utc(2028, 9, 1),
      qtyBox: 2,
      hargaBeliPerSatuan: 4500,
    );

    // Tambah batch Cetirizine yang SUDAH kedaluwarsa -> wajib diblokir
    await stokRepo.tambahBatchStokAwal(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      produkId: SeedData.produkCetirizineId,
      noBatch: 'CTZ-EXP',
      tglEd: DateTime.utc(2026, 12, 25),
      qtyBox: 1,
      hargaBeliPerSatuan: 4800,
    );

    await expectLater(
      () => kasirRepo.prosesPenjualan(
        outletId: SeedData.defaultOutletId,
        actor: pegawai,
        shiftId: shift.id,
        items: const <KasirCartLineInput>[
          KasirCartLineInput(
            produkId: SeedData.produkCetirizineId,
            qtyStrip: 1,
          ),
        ],
        metode: MetodePembayaran.tunai,
        dibayarRupiah: 10000,
        nowOverride: now,
      ),
      throwsA(isA<StateError>()),
    );

    // Tambah batch Amoxicillin (Obat Keras) -> tolak bila tanpa data resep
    await stokRepo.tambahBatchStokAwal(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      produkId: SeedData.produkAmoxicillinId,
      noBatch: 'AMX-28',
      tglEd: DateTime.utc(2028, 6, 1),
      qtyBox: 2,
      hargaBeliPerSatuan: 6200,
    );

    await expectLater(
      () => kasirRepo.prosesPenjualan(
        outletId: SeedData.defaultOutletId,
        actor: pegawai,
        shiftId: shift.id,
        items: const <KasirCartLineInput>[
          KasirCartLineInput(
            produkId: SeedData.produkAmoxicillinId,
            qtyStrip: 2,
          ),
        ],
        metode: MetodePembayaran.tunai,
        dibayarRupiah: 20000,
        nowOverride: now,
      ),
      throwsA(isA<ArgumentError>()),
    );

    // Diskon 10% (> 5%) oleh Pegawai tanpa PIN Pemilik harus ditolak
    await expectLater(
      () => kasirRepo.prosesPenjualan(
        outletId: SeedData.defaultOutletId,
        actor: pegawai,
        shiftId: shift.id,
        items: const <KasirCartLineInput>[
          KasirCartLineInput(
            produkId: SeedData.produkParacetamolId,
            qtyStrip: 10,
          ),
        ],
        diskonPersen: 10,
        metode: MetodePembayaran.tunai,
        dibayarRupiah: 50000,
        nowOverride: now,
      ),
      throwsA(isA<StateError>()),
    );

    // Dengan PIN Pemilik valid (123456) + Resep Dokter -> penjualan berhasil & FEFO terpecah 6 + 4!
    final struk = await kasirRepo.prosesPenjualan(
      outletId: SeedData.defaultOutletId,
      actor: pegawai,
      shiftId: shift.id,
      items: const <KasirCartLineInput>[
        KasirCartLineInput(
          produkId: SeedData.produkParacetamolId,
          qtyStrip: 10, // 6 dari NEAR + 4 dari FAR
        ),
        KasirCartLineInput(
          produkId: SeedData.produkAmoxicillinId,
          qtyStrip: 2,
        ),
      ],
      diskonPersen: 10,
      metode: MetodePembayaran.tunai,
      dibayarRupiah: 100000,
      resep: const ResepInput(
        namaPasien: 'Ibu Sari',
        namaDokter: 'dr. Hendra',
      ),
      ownerPin: '123456',
      nowOverride: now,
    );

    // Subtotal: (10 * 5000) + (2 * 7500) = 65.000; Diskon 10% = 6.500; Total = 58.500
    expect(struk.penjualan.subtotal, 65000);
    expect(struk.penjualan.total, 58500);
    expect(struk.penjualan.kembali, 41500);
    expect(struk.items, hasLength(3)); // 2 slice Paracetamol + 1 slice Amoxicillin
    expect(struk.totalHpp, (6 * 4100) + (4 * 4500) + (2 * 6200));

    // Verifikasi teks & byte ESC/POS struk 58mm
    final text58 = StrukThermalFormatter.formatStruk58mmText(
      struk,
      namaApotek: 'Apotek Sehat',
    );
    expect(text58, contains('RESEP DOKTER'));
    expect(text58, contains('Ibu Sari'));
    expect(
      StrukThermalFormatter.buildEscPos58mmBytes(
        struk,
        namaApotek: 'Apotek Sehat',
      ),
      isNotEmpty,
    );

    // Saldo batch setelah penjualan: NEAR = 0, FAR = 16
    var saldo = await stokRepo.getBatchSaldoMap(SeedData.defaultOutletId);
    expect(saldo[bNear.id], 0);
    expect(saldo[bFar.id], 16);

    // Pembatalan oleh Pegawai tanpa PIN -> masuk antrean persetujuan, stok belum kembali
    final langsung = await kasirRepo.ajukanAtauEksekusiBatalPenjualan(
      outletId: SeedData.defaultOutletId,
      actor: pegawai,
      penjualanId: struk.penjualan.id,
      alasan: 'Salah input jumlah',
    );
    expect(langsung, isFalse);
    saldo = await stokRepo.getBatchSaldoMap(SeedData.defaultOutletId);
    expect(saldo[bNear.id], 0);

    // Pemilik mengeksekusi pembatalan -> stok kembali utuh (NEAR=6, FAR=20) & baris penjualan TIDAK dihapus
    await kasirRepo.eksekusiBatalPenjualanDisetujui(
      outletId: SeedData.defaultOutletId,
      ownerActor: pemilik,
      penjualanId: struk.penjualan.id,
    );
    saldo = await stokRepo.getBatchSaldoMap(SeedData.defaultOutletId);
    expect(saldo[bNear.id], 6);
    expect(saldo[bFar.id], 20);

    final rowAfter = await (db.select(db.penjualans)
          ..where((p) => p.id.equals(struk.penjualan.id)))
        .getSingle();
    expect(rowAfter.status, StatusPenjualan.dibatalkan.kode);
  });

  testWidgets('KasirScreen tampil bersih tanpa overflow di Tablet (1280x840) dan HP (390x844)', (tester) async {
    await stokRepo.tambahBatchStokAwal(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      produkId: SeedData.produkParacetamolId,
      noBatch: 'PCM-POS',
      tglEd: DateTime.utc(2028, 5, 1),
      qtyBox: 2,
      hargaBeliPerSatuan: 4300,
    );

    for (final size in const <Size>[Size(1280, 840), Size(390, 844)]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(
        ProviderScope(
          overrides: <Override>[
            appDatabaseProvider.overrideWithValue(db),
          ],
          child: MaterialApp(
            theme: AppTheme.lightTheme(),
            home: const Scaffold(body: KasirScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Meja Kasir & Struk Penjualan (FEFO)'), findsOneWidget);
      expect(find.textContaining('Paracetamol 500 mg'), findsWidgets);
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
