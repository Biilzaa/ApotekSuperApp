import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../constants/app_constants.dart';
import 'app_database.dart';

/// Pengisi data awal (seed) idempoten untuk instalasi baru & pengujian.
class SeedData {
  SeedData._();

  static const String defaultOutletId = '00000000-0000-4000-8000-000000000001';
  static const String defaultPengaturanId =
      '00000000-0000-4000-8000-000000000002';

  static const String pemilikBudiId = '00000000-0000-4000-8000-000000000011';
  static const String pegawaiRinaId = '00000000-0000-4000-8000-000000000012';
  static const String pegawaiDodiId = '00000000-0000-4000-8000-000000000013';

  static const String supplierBspId = '00000000-0000-4000-8000-000000000021';
  static const String supplierEnsevalId =
      '00000000-0000-4000-8000-000000000022';
  static const String supplierAmsId = '00000000-0000-4000-8000-000000000023';

  static const String produkParacetamolId =
      '00000000-0000-4000-8000-000000000031';
  static const String produkAmoxicillinId =
      '00000000-0000-4000-8000-000000000032';
  static const String produkVitaminCId =
      '00000000-0000-4000-8000-000000000033';
  static const String produkAntasidaId =
      '00000000-0000-4000-8000-000000000034';
  static const String produkCetirizineId =
      '00000000-0000-4000-8000-000000000035';
  static const String produkKasaSterilId =
      '00000000-0000-4000-8000-000000000036';

  /// Menghitung hash SHA-256 PIN sesuai kontrak `apotek_pin_v1:$outletId:$penggunaId:$pin`.
  static String hashPin({
    required String outletId,
    required String penggunaId,
    required String pin,
  }) {
    return sha256
        .convert(utf8.encode('apotek_pin_v1:$outletId:$penggunaId:$pin'))
        .toString();
  }

  /// Memastikan data awal outlet, pengguna, pengaturan, supplier, dan contoh
  /// produk sudah tersedia. Aman dipanggil berkali-kali (idempoten).
  static Future<void> ensureInitialData(AppDatabase db) async {
    await db.transaction(() async {
      final existingOutlet =
          await (db.select(db.outlets)..limit(1)).getSingleOrNull();
      if (existingOutlet != null) {
        return;
      }

      final now = DateTime.now().toUtc();

      // 1. Outlet utama
      await db.into(db.outlets).insert(
            OutletsCompanion.insert(
              id: defaultOutletId,
              nama: AppConstants.defaultOutletName,
              alamat: 'Jl. Kesehatan Raya No. 12, Bandung',
              createdBy: const Value(pemilikBudiId),
              createdAt: now,
              updatedAt: now,
            ),
          );

      // 2. Pengguna awal (1 Pemilik + 2 Pegawai)
      await db.batch((Batch batch) {
        batch.insertAll(db.penggunas, <PenggunasCompanion>[
          PenggunasCompanion.insert(
            id: pemilikBudiId,
            outletId: defaultOutletId,
            nama: 'Pak Budi',
            peran: PeranPengguna.pemilik.kode,
            pinHash: hashPin(
              outletId: defaultOutletId,
              penggunaId: pemilikBudiId,
              pin: '123456',
            ),
            aktif: true,
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          PenggunasCompanion.insert(
            id: pegawaiRinaId,
            outletId: defaultOutletId,
            nama: 'Rina',
            peran: PeranPengguna.pegawai.kode,
            pinHash: hashPin(
              outletId: defaultOutletId,
              penggunaId: pegawaiRinaId,
              pin: '111111',
            ),
            aktif: true,
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          PenggunasCompanion.insert(
            id: pegawaiDodiId,
            outletId: defaultOutletId,
            nama: 'Dodi',
            peran: PeranPengguna.pegawai.kode,
            pinHash: hashPin(
              outletId: defaultOutletId,
              penggunaId: pegawaiDodiId,
              pin: '222222',
            ),
            aktif: true,
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
        ]);
      });

      // 3. Pengaturan awal outlet sesuai AppConstants
      await db.into(db.pengaturans).insert(
            PengaturansCompanion.insert(
              id: defaultPengaturanId,
              outletId: defaultOutletId,
              modalLaciDefault:
                  const Value(AppConstants.defaultModalLaciRupiah),
              batasDiskonPersen:
                  const Value(AppConstants.defaultBatasDiskonPersen),
              marginPerGolonganJson:
                  jsonEncode(GolonganObat.defaultMarginMap),
              peringatanEdBulanJson:
                  Value(jsonEncode(AppConstants.defaultPeringatanEdBulan)),
              wajibFotoResep: const Value(false),
              createdBy: const Value(pemilikBudiId),
              createdAt: now,
              updatedAt: now,
            ),
          );

      // 4. Tiga supplier PBF resmi realistis Indonesia
      await db.batch((Batch batch) {
        batch.insertAll(db.suppliers, <SuppliersCompanion>[
          SuppliersCompanion.insert(
            id: supplierBspId,
            outletId: defaultOutletId,
            nama: 'PT Bina San Prima (BSP)',
            noWa: const Value('6281200001001'),
            terminHari: const Value(30),
            alamat: const Value('Kawasan Industri Soekarno-Hatta, Bandung'),
            catatan: const Value('Nomor WA contoh data awal - PBF obat generik & ethical'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          SuppliersCompanion.insert(
            id: supplierEnsevalId,
            outletId: defaultOutletId,
            nama: 'PT Enseval Putera Megatrading',
            noWa: const Value('6281200001002'),
            terminHari: const Value(30),
            alamat: const Value('Jl. Pulo Lentut No. 10, Kawasan Industri Pulogadung'),
            catatan: const Value('Nomor WA contoh data awal - PBF OTC, suplemen & nutrisi'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          SuppliersCompanion.insert(
            id: supplierAmsId,
            outletId: defaultOutletId,
            nama: 'PT Antar Mitra Sembada (AMS)',
            noWa: const Value('6281200001003'),
            terminHari: const Value(14),
            alamat: const Value('Jl. Pos Pengumben Raya No. 8, Jakarta Barat'),
            catatan: const Value('Nomor WA contoh data awal - PBF alkes & obat bebas'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
        ]);
      });

      // 5. Enam produk obat/alkes contoh realistis sesuai mockup
      await db.batch((Batch batch) {
        batch.insertAll(db.produks, <ProduksCompanion>[
          ProduksCompanion.insert(
            id: produkParacetamolId,
            outletId: defaultOutletId,
            barcode: const Value('8999999001018'),
            nama: 'Paracetamol 500 mg',
            golongan: GolonganObat.bebas.kode,
            kategori: const Value('Analgesik & Antipiretik'),
            satuanDasar: const Value(AppConstants.defaultSatuanDasar),
            isiPerBox: const Value(10),
            stokMinimum: const Value(20),
            hargaBeliTerakhir: const Value(4300),
            hargaJual: 5000,
            wajibResep: const Value(false),
            rak: const Value('A-01'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          ProduksCompanion.insert(
            id: produkAmoxicillinId,
            outletId: defaultOutletId,
            barcode: const Value('8999999001025'),
            nama: 'Amoxicillin 500 mg',
            golongan: GolonganObat.keras.kode,
            kategori: const Value('Antibiotik'),
            satuanDasar: const Value(AppConstants.defaultSatuanDasar),
            isiPerBox: const Value(10),
            stokMinimum: const Value(15),
            hargaBeliTerakhir: const Value(6200),
            hargaJual: 7500,
            wajibResep: const Value(true),
            rak: const Value('K-01'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          ProduksCompanion.insert(
            id: produkVitaminCId,
            outletId: defaultOutletId,
            barcode: const Value('8999999001032'),
            nama: 'Vitamin C 1000 mg',
            golongan: GolonganObat.suplemen.kode,
            kategori: const Value('Vitamin & Daya Tahan'),
            satuanDasar: const Value(AppConstants.defaultSatuanDasar),
            isiPerBox: const Value(3),
            stokMinimum: const Value(9),
            hargaBeliTerakhir: const Value(12000),
            hargaJual: 15000,
            wajibResep: const Value(false),
            rak: const Value('S-01'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          ProduksCompanion.insert(
            id: produkAntasidaId,
            outletId: defaultOutletId,
            barcode: const Value('8999999001049'),
            nama: 'Antasida Doen Tablet',
            golongan: GolonganObat.bebas.kode,
            kategori: const Value('Saluran Cerna'),
            satuanDasar: const Value(AppConstants.defaultSatuanDasar),
            isiPerBox: const Value(10),
            stokMinimum: const Value(15),
            hargaBeliTerakhir: const Value(2600),
            hargaJual: 3000,
            wajibResep: const Value(false),
            rak: const Value('A-02'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          ProduksCompanion.insert(
            id: produkCetirizineId,
            outletId: defaultOutletId,
            barcode: const Value('8999999001056'),
            nama: 'Cetirizine 10 mg',
            golongan: GolonganObat.bebasTerbatas.kode,
            kategori: const Value('Antialergi'),
            satuanDasar: const Value(AppConstants.defaultSatuanDasar),
            isiPerBox: const Value(10),
            stokMinimum: const Value(10),
            hargaBeliTerakhir: const Value(4800),
            hargaJual: 5500,
            wajibResep: const Value(false),
            rak: const Value('B-01'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          ProduksCompanion.insert(
            id: produkKasaSterilId,
            outletId: defaultOutletId,
            barcode: const Value(null),
            nama: 'Kasa Steril Hydrophile 16x16',
            golongan: GolonganObat.alkes.kode,
            kategori: const Value('Pembalut & Luka'),
            satuanDasar: const Value(AppConstants.defaultSatuanDasar),
            isiPerBox: const Value(1),
            stokMinimum: const Value(10),
            hargaBeliTerakhir: const Value(6000),
            hargaJual: 7500,
            wajibResep: const Value(false),
            rak: const Value('D-01'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
        ]);
      });
    });
  }

  /// Mengisi data operasional contoh nyata (batch stok dengan variasi ED aman,
  /// mendekati 6/3 bulan, sudah kedaluwarsa, faktur tempo jatuh tempo <= 7 hari,
  /// shift kasir aktif, dan contoh penjualan hari ini) saat aplikasi dijalankan
  /// di perangkat. Idempoten dan tidak mengubah kontrak `ensureInitialData`.
  static Future<void> ensureOperationalDemoData(
    AppDatabase db, {
    DateTime? nowOverride,
  }) async {
    await ensureInitialData(db);
    await db.transaction(() async {
      final existingBatch =
          await (db.select(db.batchs)..limit(1)).getSingleOrNull();
      if (existingBatch != null) {
        return;
      }

      final now = (nowOverride ?? DateTime.now()).toUtc();
      const bPcmNear = '00000000-0000-4000-8000-000000000101';
      const bPcmFar = '00000000-0000-4000-8000-000000000102';
      const bAmox = '00000000-0000-4000-8000-000000000103';
      const bVitC = '00000000-0000-4000-8000-000000000104';
      const bAntasida = '00000000-0000-4000-8000-000000000105';
      const bCtzExp = '00000000-0000-4000-8000-000000000106';
      const bKasa = '00000000-0000-4000-8000-000000000107';
      const penerimaanDemoId = '00000000-0000-4000-8000-000000000201';
      const hutangDemoId = '00000000-0000-4000-8000-000000000202';
      const shiftDemoId = '00000000-0000-4000-8000-000000000301';
      const jualDemoId = '00000000-0000-4000-8000-000000000302';

      await db.into(db.penerimaans).insert(
            PenerimaansCompanion.insert(
              id: penerimaanDemoId,
              outletId: defaultOutletId,
              supplierId: supplierBspId,
              noFaktur: 'FK-BSP-2026-1201',
              tglFaktur: now.subtract(const Duration(days: 25)),
              jenisBayar: JenisBayarPenerimaan.tempo.kode,
              jatuhTempo: Value(now.add(const Duration(days: 5))),
              totalRupiah: const Value(312000),
              createdBy: const Value(pegawaiRinaId),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.into(db.hutangs).insert(
            HutangsCompanion.insert(
              id: hutangDemoId,
              outletId: defaultOutletId,
              penerimaanId: penerimaanDemoId,
              supplierId: supplierBspId,
              total: 312000,
              jatuhTempo: now.add(const Duration(days: 5)),
              status: Value(StatusHutang.belumLunas.kode),
              createdBy: const Value(pegawaiRinaId),
              createdAt: now,
              updatedAt: now,
            ),
          );

      await db.batch((Batch b) {
        b.insertAll(db.batchs, <BatchsCompanion>[
          BatchsCompanion.insert(
            id: bPcmNear,
            outletId: defaultOutletId,
            produkId: produkParacetamolId,
            noBatch: 'PCM-27A',
            tglEd: now.add(const Duration(days: 125)), // <= 6 bulan (Kuning)
            hargaBeliPerSatuan: 4200,
            penerimaanId: const Value(penerimaanDemoId),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          BatchsCompanion.insert(
            id: bPcmFar,
            outletId: defaultOutletId,
            produkId: produkParacetamolId,
            noBatch: 'PCM-28B',
            tglEd: now.add(const Duration(days: 540)),
            hargaBeliPerSatuan: 4300,
            penerimaanId: const Value(penerimaanDemoId),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          BatchsCompanion.insert(
            id: bAmox,
            outletId: defaultOutletId,
            produkId: produkAmoxicillinId,
            noBatch: 'AMX-28A',
            tglEd: now.add(const Duration(days: 480)),
            hargaBeliPerSatuan: 6200,
            penerimaanId: const Value(penerimaanDemoId),
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          BatchsCompanion.insert(
            id: bVitC,
            outletId: defaultOutletId,
            produkId: produkVitaminCId,
            noBatch: 'VITC-27K',
            tglEd: now.add(const Duration(days: 55)), // <= 3 bulan (Merah)
            hargaBeliPerSatuan: 12000,
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          BatchsCompanion.insert(
            id: bAntasida,
            outletId: defaultOutletId,
            produkId: produkAntasidaId,
            noBatch: 'ANT-28A',
            tglEd: now.add(const Duration(days: 600)),
            hargaBeliPerSatuan: 2600,
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          BatchsCompanion.insert(
            id: bCtzExp,
            outletId: defaultOutletId,
            produkId: produkCetirizineId,
            noBatch: 'CTZ-EXP',
            tglEd: now.subtract(const Duration(days: 10)), // Sudah ED
            hargaBeliPerSatuan: 4800,
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
          BatchsCompanion.insert(
            id: bKasa,
            outletId: defaultOutletId,
            produkId: produkKasaSterilId,
            noBatch: 'KASA-28A',
            tglEd: now.add(const Duration(days: 650)),
            hargaBeliPerSatuan: 6000,
            createdBy: const Value(pemilikBudiId),
            createdAt: now,
            updatedAt: now,
          ),
        ]);

        b.insertAll(db.mutasiStoks, <MutasiStoksCompanion>[
          MutasiStoksCompanion.insert(
            id: '00000000-0000-4000-8000-000000000111',
            outletId: defaultOutletId,
            batchId: bPcmNear,
            produkId: produkParacetamolId,
            jenis: JenisMutasiStok.terima.kode,
            qty: 10,
            refId: const Value(penerimaanDemoId),
            keterangan: const Value('Saldo awal faktur FK-BSP-2026-1201'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now.subtract(const Duration(hours: 3)),
            updatedAt: now.subtract(const Duration(hours: 3)),
          ),
          MutasiStoksCompanion.insert(
            id: '00000000-0000-4000-8000-000000000112',
            outletId: defaultOutletId,
            batchId: bPcmFar,
            produkId: produkParacetamolId,
            jenis: JenisMutasiStok.terima.kode,
            qty: 20,
            refId: const Value(penerimaanDemoId),
            keterangan: const Value('Saldo awal faktur FK-BSP-2026-1201'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now.subtract(const Duration(hours: 3)),
            updatedAt: now.subtract(const Duration(hours: 3)),
          ),
          MutasiStoksCompanion.insert(
            id: '00000000-0000-4000-8000-000000000113',
            outletId: defaultOutletId,
            batchId: bAmox,
            produkId: produkAmoxicillinId,
            jenis: JenisMutasiStok.terima.kode,
            qty: 30,
            refId: const Value(penerimaanDemoId),
            keterangan: const Value('Saldo awal faktur FK-BSP-2026-1201'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now.subtract(const Duration(hours: 3)),
            updatedAt: now.subtract(const Duration(hours: 3)),
          ),
          MutasiStoksCompanion.insert(
            id: '00000000-0000-4000-8000-000000000114',
            outletId: defaultOutletId,
            batchId: bVitC,
            produkId: produkVitaminCId,
            jenis: JenisMutasiStok.terima.kode,
            qty: 4, // < stokMinimum 9 -> masuk Saran Belanja
            keterangan: const Value('Saldo awal opname'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now.subtract(const Duration(hours: 3)),
            updatedAt: now.subtract(const Duration(hours: 3)),
          ),
          MutasiStoksCompanion.insert(
            id: '00000000-0000-4000-8000-000000000115',
            outletId: defaultOutletId,
            batchId: bAntasida,
            produkId: produkAntasidaId,
            jenis: JenisMutasiStok.terima.kode,
            qty: 26,
            keterangan: const Value('Saldo awal opname'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now.subtract(const Duration(hours: 3)),
            updatedAt: now.subtract(const Duration(hours: 3)),
          ),
          MutasiStoksCompanion.insert(
            id: '00000000-0000-4000-8000-000000000116',
            outletId: defaultOutletId,
            batchId: bCtzExp,
            produkId: produkCetirizineId,
            jenis: JenisMutasiStok.terima.kode,
            qty: 6, // Sudah ED -> diblokir kasir & stok layak = 0 (< min 10)
            keterangan: const Value('Batch karantina kedaluwarsa'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now.subtract(const Duration(hours: 3)),
            updatedAt: now.subtract(const Duration(hours: 3)),
          ),
          MutasiStoksCompanion.insert(
            id: '00000000-0000-4000-8000-000000000117',
            outletId: defaultOutletId,
            batchId: bKasa,
            produkId: produkKasaSterilId,
            jenis: JenisMutasiStok.terima.kode,
            qty: 4, // < stokMinimum 10 -> masuk Saran Belanja
            keterangan: const Value('Saldo awal opname'),
            createdBy: const Value(pemilikBudiId),
            createdAt: now.subtract(const Duration(hours: 3)),
            updatedAt: now.subtract(const Duration(hours: 3)),
          ),
        ]);
      });

      // Shift aktif pagi oleh Rina + 1 transaksi penjualan tunai hari ini
      await db.into(db.shifts).insert(
            ShiftsCompanion.insert(
              id: shiftDemoId,
              outletId: defaultOutletId,
              penggunaBuka: pegawaiRinaId,
              waktuBuka: now.subtract(const Duration(hours: 2)),
              modalAwal: AppConstants.defaultModalLaciRupiah,
              status: Value(StatusShift.buka.kode),
              createdBy: const Value(pegawaiRinaId),
              createdAt: now.subtract(const Duration(hours: 2)),
              updatedAt: now.subtract(const Duration(hours: 2)),
            ),
          );

      await db.into(db.penjualans).insert(
            PenjualansCompanion.insert(
              id: jualDemoId,
              outletId: defaultOutletId,
              shiftId: shiftDemoId,
              noStruk: 'INV-DEMO-0001',
              waktu: now.subtract(const Duration(minutes: 40)),
              subtotal: 13000,
              total: 13000,
              metode: MetodePembayaran.tunai.kode,
              dibayar: 20000,
              kembali: const Value(7000),
              status: Value(StatusPenjualan.selesai.kode),
              createdBy: const Value(pegawaiRinaId),
              createdAt: now.subtract(const Duration(minutes: 40)),
              updatedAt: now.subtract(const Duration(minutes: 40)),
            ),
          );

      await db.batch((Batch b) {
        b.insertAll(db.penjualanItems, <PenjualanItemsCompanion>[
          PenjualanItemsCompanion.insert(
            id: '00000000-0000-4000-8000-000000000311',
            outletId: defaultOutletId,
            penjualanId: jualDemoId,
            produkId: produkParacetamolId,
            batchId: bPcmNear,
            qty: 2,
            harga: 5000,
            hpp: 4200,
            subtotal: 10000,
            createdBy: const Value(pegawaiRinaId),
            createdAt: now.subtract(const Duration(minutes: 40)),
            updatedAt: now.subtract(const Duration(minutes: 40)),
          ),
          PenjualanItemsCompanion.insert(
            id: '00000000-0000-4000-8000-000000000312',
            outletId: defaultOutletId,
            penjualanId: jualDemoId,
            produkId: produkAntasidaId,
            batchId: bAntasida,
            qty: 1,
            harga: 3000,
            hpp: 2600,
            subtotal: 3000,
            createdBy: const Value(pegawaiRinaId),
            createdAt: now.subtract(const Duration(minutes: 40)),
            updatedAt: now.subtract(const Duration(minutes: 40)),
          ),
        ]);

        b.insertAll(db.mutasiStoks, <MutasiStoksCompanion>[
          MutasiStoksCompanion.insert(
            id: '00000000-0000-4000-8000-000000000321',
            outletId: defaultOutletId,
            batchId: bPcmNear,
            produkId: produkParacetamolId,
            jenis: JenisMutasiStok.jual.kode,
            qty: -2,
            refId: const Value(jualDemoId),
            keterangan: const Value('Penjualan INV-DEMO-0001'),
            createdBy: const Value(pegawaiRinaId),
            createdAt: now.subtract(const Duration(minutes: 40)),
            updatedAt: now.subtract(const Duration(minutes: 40)),
          ),
          MutasiStoksCompanion.insert(
            id: '00000000-0000-4000-8000-000000000322',
            outletId: defaultOutletId,
            batchId: bAntasida,
            produkId: produkAntasidaId,
            jenis: JenisMutasiStok.jual.kode,
            qty: -1,
            refId: const Value(jualDemoId),
            keterangan: const Value('Penjualan INV-DEMO-0001'),
            createdBy: const Value(pegawaiRinaId),
            createdAt: now.subtract(const Duration(minutes: 40)),
            updatedAt: now.subtract(const Duration(minutes: 40)),
          ),
        ]);
      });
    });
  }
}
