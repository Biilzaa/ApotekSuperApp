import 'package:apotek_app/app/theme/app_theme.dart';
import 'package:apotek_app/core/db/app_database.dart';
import 'package:apotek_app/core/db/seed_data.dart';
import 'package:apotek_app/core/providers/database_provider.dart';
import 'package:apotek_app/features/auth/providers/auth_providers.dart';
import 'package:apotek_app/features/dashboard/data/dashboard_repository.dart';
import 'package:apotek_app/features/dashboard/presentation/dashboard_screen.dart';
import 'package:apotek_app/features/pengaturan/presentation/pengaturan_screen.dart';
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
    await SeedData.ensureOperationalDemoData(
      db,
      nowOverride: DateTime.utc(2026, 12, 25, 10),
    );
  });

  tearDown(() async {
    await db.close();
  });

  test('DashboardRepository menghitung Omzet, HPP FEFO, Laba Kotor, Stok Menipis, Peringatan ED, dan Hutang <= 7 Hari secara akurat', () async {
    final repo = DashboardRepository(db);
    final summary = await repo
        .watchSummary(
          outletId: SeedData.defaultOutletId,
          referenceDate: DateTime.utc(2026, 12, 25, 11),
        )
        .first;

    // Penjualan demo: 2 strip Paracetamol (@5000, HPP @4200) + 1 strip Antasida (@3000, HPP @2600)
    // Omzet = 13.000, HPP = 8.400 + 2.600 = 11.000, Laba Kotor = 2.000
    expect(summary.omzetHariIni, 13000);
    expect(summary.hppHariIni, 11000);
    expect(summary.labaKotorHariIni, 2000);
    expect(summary.jumlahTransaksiHariIni, 1);

    // Stok menipis: Vitamin C (4 < 9), Cetirizine layak jual (0 < 10), Kasa Steril (4 < 10) = 3 obat
    expect(summary.stokMenipisCount, 3);
    // Batch mendekati ED: Paracetamol (+125 hr <= 6 bln) & Vitamin C (+55 hr <= 3 bln) = 2 batch
    expect(summary.batchMendekatiEdCount, 2);
    // Batch sudah ED: Cetirizine (-10 hr) = 1 batch
    expect(summary.batchSudahEdCount, 1);
    // Hutang <= 7 hari: FK-BSP-2026-1201 (+5 hari, Rp312.000) = 1 faktur
    expect(summary.hutangJatuhTempo7HariCount, 1);
    expect(summary.hutangJatuhTempo7HariRupiah, 312000);
  });

  testWidgets('DashboardScreen & PengaturanScreen tampil bersih di Tablet (1280x840) dan HP Pemilik (390x844)', (tester) async {
    final pemilik = (await db.select(db.penggunas).get())
        .firstWhere((u) => u.id == SeedData.pemilikBudiId);

    for (final size in const <Size>[Size(1280, 840), Size(390, 844)]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(
        ProviderScope(
          overrides: <Override>[appDatabaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            theme: AppTheme.lightTheme(),
            home: const Scaffold(body: DashboardScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Dashboard Harian Apotek'), findsOneWidget);
      expect(find.textContaining('Rp13.000'), findsWidgets);

      final container = ProviderContainer(
        overrides: <Override>[appDatabaseProvider.overrideWithValue(db)],
      );
      container.read(currentUserProvider.notifier).state = pemilik;
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: AppTheme.lightTheme(),
            home: const Scaffold(body: PengaturanScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Pengaturan Parameter Apotek'), findsOneWidget);
      expect(find.text('Simpan Pengaturan Apotek'), findsOneWidget);
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
