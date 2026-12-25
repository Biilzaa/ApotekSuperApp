import 'package:apotek_app/app/theme/app_theme.dart';
import 'package:apotek_app/core/constants/app_constants.dart';
import 'package:apotek_app/core/db/app_database.dart';
import 'package:apotek_app/core/db/seed_data.dart';
import 'package:apotek_app/core/providers/database_provider.dart';
import 'package:apotek_app/core/utils/fefo_calculator.dart';
import 'package:apotek_app/features/stok/data/stok_repository.dart';
import 'package:apotek_app/features/stok/presentation/stok_screen.dart';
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
  late StokRepository repo;
  late PenggunaRow pemilik;
  late PenggunaRow pegawai;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureInitialData(db);
    repo = StokRepository(db);
    final users = await db.select(db.penggunas).get();
    pemilik = users.firstWhere((u) => u.id == SeedData.pemilikBudiId);
    pegawai = users.firstWhere((u) => u.id == SeedData.pegawaiRinaId);
  });

  tearDown(() async {
    await db.close();
  });

  test('tambahBatchStokAwal mengonversi box+strip, klasifikasi ED, kartu stok, dan blokir saldo negatif', () async {
    final refDate = DateTime.utc(2026, 12, 25);

    // Paracetamol isiPerBox = 10: 2 box + 5 strip = 25 strip (ED aman)
    final bAman = await repo.tambahBatchStokAwal(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      produkId: SeedData.produkParacetamolId,
      noBatch: 'PCM-AMAN',
      tglEd: DateTime.utc(2028, 1, 15),
      qtyBox: 2,
      qtyStrip: 5,
      hargaBeliPerSatuan: 4300,
    );

    // Batch kedua sudah kedaluwarsa (10 strip)
    final bExp = await repo.tambahBatchStokAwal(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      produkId: SeedData.produkParacetamolId,
      noBatch: 'PCM-EXP',
      tglEd: DateTime.utc(2026, 12, 1),
      qtyBox: 1,
      qtyStrip: 0,
      hargaBeliPerSatuan: 4100,
    );

    final summaries = await repo
        .watchProdukStokSummaries(
          outletId: SeedData.defaultOutletId,
          referenceDate: refDate,
        )
        .first;
    final pcm = summaries.firstWhere(
      (s) => s.produk.id == SeedData.produkParacetamolId,
    );

    expect(pcm.totalStokStrip, 35);
    expect(pcm.stokLayakJualStrip, 25);
    expect(pcm.stokKedaluwarsaStrip, 10);
    expect(pcm.worstActiveEdStatus, EdStatus.kedaluwarsa);
    expect(pcm.isBelowMinimum, isFalse);

    // Tolak pengurangan melebihi saldo batch
    await expectLater(
      () => repo.catatMutasiKeluarBatch(
        outletId: SeedData.defaultOutletId,
        actor: pegawai,
        batchId: bExp.id,
        jenis: JenisMutasiStok.musnah,
        qtyStripKeluar: 15,
        alasan: 'Melebihi saldo',
      ),
      throwsA(isA<StateError>()),
    );

    // Pemusnahan 10 strip batch kedaluwarsa berhasil
    await repo.catatMutasiKeluarBatch(
      outletId: SeedData.defaultOutletId,
      actor: pegawai,
      batchId: bExp.id,
      jenis: JenisMutasiStok.musnah,
      qtyStripKeluar: 10,
      alasan: 'Karantina & pemusnahan obat ED',
    );

    final kartu = await repo
        .watchKartuStok(
          outletId: SeedData.defaultOutletId,
          produkId: SeedData.produkParacetamolId,
        )
        .first;
    expect(kartu, hasLength(3));
    expect(kartu.first.saldoSetelahStrip, 25); // Terbaru: 35 - 10 = 25
    expect(bAman.noBatch, 'PCM-AMAN');
  });

  test('Stok Opname oleh Pegawai menunggu persetujuan Pemilik lalu menyesuaikan mutasi_stok saat disetujui', () async {
    final batch = await repo.tambahBatchStokAwal(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      produkId: SeedData.produkAmoxicillinId,
      noBatch: 'AMX-01',
      tglEd: DateTime.utc(2028, 5, 1),
      qtyBox: 2,
      hargaBeliPerSatuan: 6200,
    );

    // Pegawai hitung fisik 18 strip (sistem 20 -> selisih -2) tanpa PIN Pemilik
    final opname = await repo.buatDanAjukanStokOpname(
      outletId: SeedData.defaultOutletId,
      actor: pegawai,
      rakFilter: 'K-01',
      qtyFisikPerBatchId: <String, int>{batch.id: 18},
      catatan: 'Opname mingguan rak K-01',
    );

    expect(opname.status, StatusStokOpname.menungguPersetujuan.kode);
    // Saldo belum berubah sebelum disetujui Pemilik
    expect((await repo.getBatchSaldoMap(SeedData.defaultOutletId))[batch.id], 20);

    final persetujuans = await db.select(db.persetujuans).get();
    expect(persetujuans, hasLength(1));
    expect(persetujuans.single.jenis, JenisPersetujuan.hasilOpname.kode);

    // Pemilik menyetujui -> saldo berubah menjadi 18 strip dan idempoten
    await repo.putuskanStokOpname(
      outletId: SeedData.defaultOutletId,
      ownerActor: pemilik,
      opnameId: opname.id,
      setujui: true,
      persetujuanId: persetujuans.single.id,
    );
    await repo.putuskanStokOpname(
      outletId: SeedData.defaultOutletId,
      ownerActor: pemilik,
      opnameId: opname.id,
      setujui: true,
    );

    expect((await repo.getBatchSaldoMap(SeedData.defaultOutletId))[batch.id], 18);
  });

  testWidgets('StokScreen tampil bersih tanpa overflow di Tablet (1280x840) dan HP (390x844)', (tester) async {
    await repo.tambahBatchStokAwal(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      produkId: SeedData.produkParacetamolId,
      noBatch: 'PCM-2028',
      tglEd: DateTime.utc(2028, 6, 1),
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
          child: Consumer(
            builder: (context, ref, _) {
              return MaterialApp(
                theme: AppTheme.lightTheme(),
                home: const Scaffold(body: StokScreen()),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Stok, Kedaluwarsa & Opname'), findsOneWidget);
      expect(find.textContaining('Paracetamol 500 mg'), findsWidgets);

      await tester.tap(find.text('Kartu Stok').first);
      await tester.pumpAndSettle();
      expect(find.textContaining('PCM-2028'), findsWidgets);

      await tester.tap(find.text('Stok Opname').first);
      await tester.pumpAndSettle();
      expect(find.text('Hitung Fisik per Batch'), findsOneWidget);

      await tester.tap(find.text('Stok & Kedaluwarsa').first);
      await tester.pumpAndSettle();
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
