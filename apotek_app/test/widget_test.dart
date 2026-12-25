import 'package:apotek_app/core/db/app_database.dart';
import 'package:apotek_app/core/db/seed_data.dart';
import 'package:apotek_app/core/providers/database_provider.dart';
import 'package:apotek_app/main.dart';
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

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureInitialData(db);
  });

  tearDown(() async {
    await db.close();
  });

  testWidgets(
    'Alur penuh Minggu 1 di Tablet: Login PIN -> Katalog Obat -> Tambah Obat Keras & Kalkulator Rp500 -> Persetujuan Hapus -> Supplier PBF',
    (WidgetTester tester) async {
      // Simulasi layar Tablet Android 10" lanskap (1280 x 840)
      tester.view.physicalSize = const Size(1280, 840);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: <Override>[
            appDatabaseProvider.overrideWithValue(db),
          ],
          child: const ApotekSuperApp(),
        ),
      );
      await tester.pumpAndSettle();

      // 1. Layar Login PIN tampil dalam Mode Terang dengan daftar petugas awal
      expect(find.textContaining('Pak Budi'), findsWidgets);
      expect(find.textContaining('Rina'), findsWidgets);

      // Pilih pegawai Rina dan masukkan PIN 111111 pada TactilePinKeypad
      await tester.tap(find.textContaining('Rina').first);
      await tester.pumpAndSettle();

      for (var i = 0; i < 6; i++) {
        await tester.tap(find.text('1').first);
        await tester.pump(const Duration(milliseconds: 30));
      }
      await tester.tap(find.text('Masuk'));
      await tester.pumpAndSettle();

      // 2. Berhasil masuk ke Pusat Katalog & Sediaan Apotek (urutan A-Z: Amoxicillin di atas)
      expect(find.textContaining('Amoxicillin 500 mg'), findsWidgets);
      expect(find.textContaining('Tambah Obat'), findsOneWidget);

      // Uji pencarian instan untuk menemukan Paracetamol 500 mg
      final searchField = find.byType(TextField).first;
      await tester.enterText(searchField, 'Paracetamol');
      await tester.pumpAndSettle();
      expect(find.textContaining('Paracetamol 500 mg'), findsWidgets);

      // Kosongkan kembali pencarian
      await tester.enterText(searchField, '');
      await tester.pumpAndSettle();

      // 3. Tambah Obat Keras baru lengkap dengan kalkulator harga otomatis Rp500
      await tester.tap(find.textContaining('Tambah Obat'));
      await tester.pumpAndSettle();

      final namaField = find.widgetWithText(
        TextField,
        'Contoh: Paracetamol 500 mg Tablet',
      );
      expect(namaField, findsOneWidget);
      await tester.enterText(namaField, 'Acyclovir 400 mg Tablet');
      await tester.pump();

      // Pilih golongan Obat Keras -> otomatis menyalakan WAJIB RESEP & margin 20%
      final obatKerasChip = find.descendant(
        of: find.byType(Dialog),
        matching: find.text('Obat Keras'),
      );
      await tester.ensureVisible(obatKerasChip.first);
      await tester.tap(obatKerasChip.first);
      await tester.pumpAndSettle();

      // Buat kode barcode internal otomatis (APT-YYMMDD-NNNN)
      final kodeInternalBtn = find.text('Kode Internal');
      await tester.ensureVisible(kodeInternalBtn);
      await tester.tap(kodeInternalBtn);
      await tester.pumpAndSettle();

      // Isi harga beli Rp10.200 per strip (+ margin 20% = Rp12.240 -> dibulatkan Rp12.000)
      final hargaBeliField = find.widgetWithText(TextField, 'Contoh: 4300');
      await tester.ensureVisible(hargaBeliField);
      await tester.enterText(hargaBeliField, '10200');
      await tester.pumpAndSettle();
      expect(find.textContaining('12.000'), findsWidgets);

      // Simpan Obat
      final simpanObatBtn = find.text('Simpan Obat');
      await tester.ensureVisible(simpanObatBtn);
      await tester.tap(simpanObatBtn);
      await tester.pumpAndSettle();

      // Obat baru muncul di katalog beserta penanda WAJIB RESEP
      expect(find.textContaining('Acyclovir 400 mg Tablet'), findsWidgets);
      expect(find.text('WAJIB RESEP'), findsWidgets);

      // Bersihkan SnackBar agar tidak menutupi tombol bawah panel inspeksi
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      // 4. Pegawai mencoba menghapus obat -> wajib lewat persetujuan pemilik
      final hapusBtn = find.text('Hapus');
      expect(hapusBtn, findsWidgets);
      await tester.ensureVisible(hapusBtn.first);
      await tester.pumpAndSettle();
      await tester.tap(hapusBtn.first);
      await tester.pumpAndSettle();

      final kirimPermintaanBtn = find.text('Kirim Permintaan ke Pemilik');
      expect(kirimPermintaanBtn, findsWidgets);
      await tester.tap(kirimPermintaanBtn.last);
      await tester.pumpAndSettle();

      // Data obat belum terhapus karena masih menunggu persetujuan pemilik
      expect(find.textContaining('Acyclovir 400 mg Tablet'), findsWidgets);

      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      // 5. Pindah ke halaman Supplier / PBF lewat Tactile Top Bar dan tambah PBF baru
      await tester.tap(find.text('Supplier / PBF').first);
      await tester.pumpAndSettle();

      expect(find.textContaining('PT Bina San Prima'), findsWidgets);

      await tester.tap(find.textContaining('Tambah Supplier'));
      await tester.pumpAndSettle();

      final namaSupplierField = find.widgetWithText(
        TextField,
        'Contoh: PT Bina San Prima (BSP)',
      );
      await tester.enterText(namaSupplierField, 'PT Kimia Farma Trading');
      await tester.pump();

      final simpanSupplierBtn = find.text('Simpan Supplier');
      await tester.ensureVisible(simpanSupplierBtn);
      await tester.tap(simpanSupplierBtn);
      await tester.pumpAndSettle();

      final supplierSearch = find.byType(TextField).first;
      await tester.enterText(supplierSearch, 'Kimia Farma');
      await tester.pumpAndSettle();
      expect(find.textContaining('PT Kimia Farma Trading'), findsWidgets);

      // Lepas pohon widget sebelum tearDown menutup database
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    },
  );

  testWidgets(
    'Tata letak responsif HP (390x844): bebas overflow pada Login PIN dan Katalog Obat',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: <Override>[
            appDatabaseProvider.overrideWithValue(db),
          ],
          child: const ApotekSuperApp(),
        ),
      );
      await tester.pumpAndSettle();

      // Login sebagai Pemilik (Pak Budi, PIN 123456) di layar HP
      await tester.tap(find.textContaining('Pak Budi').first);
      await tester.pumpAndSettle();

      for (final digit in <String>['1', '2', '3', '4', '5', '6']) {
        final digitFinder = find.text(digit).first;
        await tester.ensureVisible(digitFinder);
        await tester.tap(digitFinder);
        await tester.pump(const Duration(milliseconds: 30));
      }

      final masukFinder = find.text('Masuk');
      await tester.ensureVisible(masukFinder);
      await tester.tap(masukFinder);
      await tester.pumpAndSettle();

      expect(find.textContaining('Amoxicillin 500 mg'), findsWidgets);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    },
  );
}
