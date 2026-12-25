import 'package:apotek_app/app/theme/app_theme.dart';
import 'package:apotek_app/core/constants/app_constants.dart';
import 'package:apotek_app/core/db/app_database.dart';
import 'package:apotek_app/core/db/seed_data.dart';
import 'package:apotek_app/core/providers/database_provider.dart';
import 'package:apotek_app/features/pembelian/data/pembelian_repository.dart';
import 'package:apotek_app/features/pembelian/presentation/pembelian_screen.dart';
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
  late PembelianRepository repo;
  late PenggunaRow pemilik;
  late PenggunaRow pegawai;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await SeedData.ensureInitialData(db);
    repo = PembelianRepository(db);
    final users = await db.select(db.penggunas).get();
    pemilik = users.firstWhere((u) => u.id == SeedData.pemilikBudiId);
    pegawai = users.firstWhere((u) => u.id == SeedData.pegawaiRinaId);
  });

  tearDown(() async {
    await db.close();
  });

  test('Alur penuh Minggu 3: Saran Belanja -> PO Pegawai -> Setujui Pemilik -> Format WA -> Penerimaan Tempo (perluCekHarga) -> Pelunasan Hutang', () async {
    // 1. Saat stok awal masih 0 (< stokMinimum), seluruh 6 produk muncul di Saran Belanja
    final saran = await repo
        .watchSaranBelanja(outletId: SeedData.defaultOutletId)
        .first;
    expect(saran, hasLength(6));
    final pcmSaran = saran.firstWhere(
      (s) => s.produk.id == SeedData.produkParacetamolId,
    );
    // stokMinimum Paracetamol = 20 -> 20 * 2 - 0 = 40 strip -> 4 box @10 strip
    expect(pcmSaran.calc.usulanBox, 4);

    // 2. Pegawai membuat PO tanpa PIN Pemilik -> status menunggu_persetujuan
    final po = await repo.buatPurchaseOrder(
      outletId: SeedData.defaultOutletId,
      actor: pegawai,
      supplierId: SeedData.supplierBspId,
      items: const <PoDraftItemInput>[
        PoDraftItemInput(
          produkId: SeedData.produkParacetamolId,
          qtyBox: 4,
          hargaPerkiraanSatuan: 4300,
        ),
      ],
    );
    expect(po.status, StatusPurchaseOrder.menungguPersetujuan.kode);

    final poDetailsBefore =
        await repo.watchPurchaseOrders(SeedData.defaultOutletId).first;
    expect(
      () => repo.formatPesanWhatsAppPo(
        poDetailsBefore.first,
        namaApotek: 'Apotek Sehat',
      ),
      throwsA(isA<StateError>()),
    );

    // 3. Pemilik menyetujui PO -> bisa diformat ke pesan WhatsApp PBF
    await repo.putuskanPurchaseOrder(
      outletId: SeedData.defaultOutletId,
      ownerActor: pemilik,
      poId: po.id,
      setujui: true,
    );
    final poApproved =
        (await repo.watchPurchaseOrders(SeedData.defaultOutletId).first).first;
    expect(poApproved.po.status, StatusPurchaseOrder.disetujui.kode);

    final waText = repo.formatPesanWhatsAppPo(
      poApproved,
      namaApotek: 'Apotek Sehat',
    );
    expect(waText, contains('SURAT PESANAN (PO)'));
    expect(waText, contains('Paracetamol 500 mg - 4 box'));

    // 4. Penerimaan faktur tempo dengan kenaikan harga beli (4300 -> 4700)
    final penerimaan = await repo.catatPenerimaanBarang(
      outletId: SeedData.defaultOutletId,
      actor: pegawai,
      supplierId: SeedData.supplierBspId,
      poId: po.id,
      noFaktur: 'FK-BSP-001',
      tglFaktur: DateTime.utc(2026, 12, 25),
      jenisBayar: JenisBayarPenerimaan.tempo,
      items: <PenerimaanItemInput>[
        PenerimaanItemInput(
          produkId: SeedData.produkParacetamolId,
          noBatch: 'PCM-BSP-28',
          tglEd: DateTime.utc(2028, 8, 31),
          qtyBox: 4, // 40 strip
          hargaBeliPerSatuan: 4700,
        ),
      ],
    );
    expect(penerimaan.totalRupiah, 40 * 4700);

    // Cek produk ditandai perluCekHarga = true dan PO menjadi selesai
    final updatedPcm = await (db.select(db.produks)
          ..where((p) => p.id.equals(SeedData.produkParacetamolId)))
        .getSingle();
    expect(updatedPcm.hargaBeliTerakhir, 4700);
    expect(updatedPcm.perluCekHarga, isTrue);

    final updatedPo = await (db.select(db.purchaseOrders)
          ..where((p) => p.id.equals(po.id)))
        .getSingle();
    expect(updatedPo.status, StatusPurchaseOrder.selesai.kode);

    // Cek Paracetamol keluar dari Saran Belanja karena stok (40) >= stokMinimum (20)
    final saranAfter = await repo
        .watchSaranBelanja(
          outletId: SeedData.defaultOutletId,
          referenceDate: DateTime.utc(2026, 12, 25),
        )
        .first;
    expect(
      saranAfter.any((s) => s.produk.id == SeedData.produkParacetamolId),
      isFalse,
    );

    // 5. Hutang tercatat belum_lunas lalu dilunasi -> masuk ke pengeluarans
    final hutangs = await repo
        .watchHutangs(
          outletId: SeedData.defaultOutletId,
          referenceDate: DateTime.utc(2026, 12, 25),
        )
        .first;
    expect(hutangs, hasLength(1));
    expect(hutangs.single.isLunas, isFalse);
    expect(hutangs.single.sisaHariJatuhTempo, 30); // termin BSP 30 hari

    await repo.lunasiHutang(
      outletId: SeedData.defaultOutletId,
      actor: pemilik,
      hutangId: hutangs.single.hutang.id,
      sumberDana: SumberKas.rekening,
      catatan: 'Transfer BCA',
    );

    final hutangsAfter = await repo
        .watchHutangs(outletId: SeedData.defaultOutletId)
        .first;
    expect(hutangsAfter.single.isLunas, isTrue);

    final pengeluarans = await db.select(db.pengeluarans).get();
    expect(pengeluarans, hasLength(1));
    expect(pengeluarans.single.jumlah, 40 * 4700);
    expect(pengeluarans.single.kategori, KategoriPengeluaran.belanjaPbf.kode);
  });

  testWidgets('PembelianScreen tampil bersih tanpa overflow di Tablet (1280x840) dan HP (390x844)', (tester) async {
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
            home: const Scaffold(body: PembelianScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Pembelian PBF, Penerimaan & Hutang'), findsOneWidget);
      expect(find.textContaining('Saran Belanja Otomatis'), findsOneWidget);

      await tester.tap(find.text('Penerimaan Faktur').first);
      await tester.pumpAndSettle();
      expect(find.textContaining('Riwayat Penerimaan Faktur'), findsOneWidget);

      await tester.tap(find.text('Hutang PBF').first);
      await tester.pumpAndSettle();
      expect(find.text('Total Hutang Belum Lunas'), findsOneWidget);

      await tester.tap(find.text('Saran Belanja & PO').first);
      await tester.pumpAndSettle();
    }

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
