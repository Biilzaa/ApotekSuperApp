import 'package:apotek_app/core/utils/fefo_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final refDate = DateTime.utc(2026, 12, 25);

  group('EdClassifier - klasifikasi tanggal kedaluwarsa & blokir ED', () {
    test('batch dengan tglEd <= hari ini diklasifikasikan kedaluwarsa dan diblokir', () {
      expect(
        EdClassifier.classify(
          tglEd: DateTime.utc(2026, 12, 24),
          referenceDate: refDate,
        ),
        EdStatus.kedaluwarsa,
      );
      expect(
        EdClassifier.classify(
          tglEd: DateTime.utc(2026, 12, 25, 23, 59),
          referenceDate: refDate,
        ),
        EdStatus.kedaluwarsa,
      );
      expect(EdStatus.kedaluwarsa.isBlockedForSale, isTrue);
    });

    test('batch <= 3 bulan masuk kritis3Bulan, <= 6 bulan masuk mendekati6Bulan, > 6 bulan aman', () {
      expect(
        EdClassifier.classify(
          tglEd: DateTime.utc(2026, 12, 26),
          referenceDate: refDate,
        ),
        EdStatus.kritis3Bulan,
      );
      expect(
        EdClassifier.classify(
          tglEd: DateTime.utc(2027, 3, 25),
          referenceDate: refDate,
        ),
        EdStatus.kritis3Bulan,
      );
      expect(
        EdClassifier.classify(
          tglEd: DateTime.utc(2027, 3, 26),
          referenceDate: refDate,
        ),
        EdStatus.mendekati6Bulan,
      );
      expect(
        EdClassifier.classify(
          tglEd: DateTime.utc(2027, 6, 25),
          referenceDate: refDate,
        ),
        EdStatus.mendekati6Bulan,
      );
      expect(
        EdClassifier.classify(
          tglEd: DateTime.utc(2027, 6, 26),
          referenceDate: refDate,
        ),
        EdStatus.aman,
      );
    });

    test('isKurangDari12Bulan mendeteksi penerimaan PBF dengan ED pendek (SOP-05)', () {
      expect(
        EdClassifier.isKurangDari12Bulan(
          tglEd: DateTime.utc(2027, 12, 24),
          referenceDate: refDate,
        ),
        isTrue,
      );
      expect(
        EdClassifier.isKurangDari12Bulan(
          tglEd: DateTime.utc(2027, 12, 25),
          referenceDate: refDate,
        ),
        isFalse,
      );
    });
  });

  group('FefoAllocator - pengambilan batch FEFO & pemecahan lintas batch', () {
    test('mengambil batch dengan ED terdekat yang belum kedaluwarsa dan memecah ke batch berikutnya beserta HPP akurat', () {
      final candidates = <FefoBatchCandidate>[
        // Sudah ED hari ini -> wajib dilewati dan dihitung sebagai diblokir
        FefoBatchCandidate(
          batchId: 'b-expired',
          noBatch: 'EXP-01',
          tglEd: DateTime.utc(2026, 12, 25),
          hargaBeliPerSatuan: 3900,
          saldoStrip: 15,
          createdAt: DateTime.utc(2026, 1, 1),
        ),
        // ED paling jauh
        FefoBatchCandidate(
          batchId: 'b-far',
          noBatch: 'FAR-03',
          tglEd: DateTime.utc(2028, 5, 10),
          hargaBeliPerSatuan: 4500,
          saldoStrip: 20,
          createdAt: DateTime.utc(2026, 10, 1),
        ),
        // ED terdekat yang layak jual (hanya ada 6 strip)
        FefoBatchCandidate(
          batchId: 'b-near',
          noBatch: 'NEAR-02',
          tglEd: DateTime.utc(2027, 4, 15),
          hargaBeliPerSatuan: 4100,
          saldoStrip: 6,
          createdAt: DateTime.utc(2026, 5, 1),
        ),
        // Saldo 0 -> dilewati
        FefoBatchCandidate(
          batchId: 'b-empty',
          noBatch: 'EMP-00',
          tglEd: DateTime.utc(2027, 2, 1),
          hargaBeliPerSatuan: 4000,
          saldoStrip: 0,
          createdAt: DateTime.utc(2026, 2, 1),
        ),
      ];

      final res = FefoAllocator.allocate(
        candidates: candidates,
        qtyStripDibutuhkan: 10,
        referenceDate: refDate,
      );

      expect(res.isFulfilled, isTrue);
      expect(res.stokKedaluwarsaDiblokirStrip, 15);
      expect(res.totalLayakJualStrip, 26);
      expect(res.slices, hasLength(2));

      // 6 strip pertama dari NEAR-02 (HPP 4100), 4 strip sisanya dari FAR-03 (HPP 4500)
      expect(res.slices[0].batchId, 'b-near');
      expect(res.slices[0].qtyStrip, 6);
      expect(res.slices[0].hppPerSatuan, 4100);

      expect(res.slices[1].batchId, 'b-far');
      expect(res.slices[1].qtyStrip, 4);
      expect(res.slices[1].hppPerSatuan, 4500);

      expect(res.totalHppRupiah, (6 * 4100) + (4 * 4500));
      expect(res.pesanPenolakan, isNull);
    });

    test('menolak penjualan bila hanya ada stok kedaluwarsa dengan pesan jelas', () {
      final res = FefoAllocator.allocate(
        candidates: <FefoBatchCandidate>[
          FefoBatchCandidate(
            batchId: 'b-exp',
            noBatch: 'EXP-99',
            tglEd: DateTime.utc(2026, 11, 30),
            hargaBeliPerSatuan: 5000,
            saldoStrip: 12,
            createdAt: DateTime.utc(2026, 1, 1),
          ),
        ],
        qtyStripDibutuhkan: 2,
        referenceDate: refDate,
      );

      expect(res.isFulfilled, isFalse);
      expect(res.stokKedaluwarsaDiblokirStrip, 12);
      expect(res.pesanPenolakan, contains('12 strip sudah kedaluwarsa'));
    });
  });

  group('StokUnitConverter, SaranBelanjaCalculator & ShiftKasCalculator', () {
    test('konversi box ke strip dan format ringkasan stok', () {
      expect(
        StokUnitConverter.toBaseStrip(qtyBox: 3, qtyStrip: 5, isiPerBox: 10),
        35,
      );
      expect(
        StokUnitConverter.formatStokLengkap(totalStrip: 25, isiPerBox: 10),
        '25 strip (2 box + 5 strip)',
      );
      expect(
        StokUnitConverter.formatStokLengkap(totalStrip: 20, isiPerBox: 10),
        '20 strip (2 box)',
      );
    });

    test('SaranBelanjaCalculator menghitung max(min*2 - stok, jual30hr/30*14 - stok) dibulatkan ke atas per box', () {
      // Skenario 1: didorong oleh stok_minimum (min=20, stok=5 -> 40-5=35 strip -> 4 box @10 = 40 strip)
      final s1 = SaranBelanjaCalculator.hitung(
        stokLayakJualStrip: 5,
        stokMinimumStrip: 20,
        terjual30HariStrip: 30, // 14 hari = 14 strip
        isiPerBox: 10,
        hargaBeliPerStrip: 4300,
      );
      expect(s1.perluPesan, isTrue);
      expect(s1.usulanBox, 4);
      expect(s1.usulanStrip, 40);
      expect(s1.estimasiSubtotalRupiah, 40 * 4300);

      // Skenario 2: didorong oleh laju penjualan 30 hari tinggi (min=10, stok=5, jual30=90 -> 14hr=42 -> 42-5=37 -> 4 box @10)
      final s2 = SaranBelanjaCalculator.hitung(
        stokLayakJualStrip: 5,
        stokMinimumStrip: 10,
        terjual30HariStrip: 90,
        isiPerBox: 10,
        hargaBeliPerStrip: 6200,
      );
      expect(s2.perluPesan, isTrue);
      expect(s2.kebutuhan14HariStrip, 42);
      expect(s2.usulanBox, 4);
      expect(s2.usulanStrip, 40);

      // Skenario 3: stok >= stokMinimum -> tidak perlu pesan
      final s3 = SaranBelanjaCalculator.hitung(
        stokLayakJualStrip: 20,
        stokMinimumStrip: 20,
        terjual30HariStrip: 100,
        isiPerBox: 10,
        hargaBeliPerStrip: 4300,
      );
      expect(s3.perluPesan, isFalse);
      expect(s3.usulanBox, 0);
    });

    test('ShiftKasCalculator menghitung kasSeharusnya dan batas wajibKeterangan Rp5.000', () {
      // Modal 300.000 + Tunai 450.000 - Pengeluaran Laci 50.000 - Setoran 0 = 700.000
      // QRIS 200.000 TIDAK masuk ke uang fisik laci!
      final pas = ShiftKasCalculator.hitungRekonsiliasi(
        modalAwal: 300000,
        penjualanTunai: 450000,
        penjualanQris: 200000,
        pengeluaranDariLaci: 50000,
        kasFisik: 696000, // selisih -4.000 (<= 5.000, belum wajib keterangan)
      );
      expect(pas.kasSeharusnya, 700000);
      expect(pas.selisih, -4000);
      expect(pas.wajibKeterangan, isFalse);

      final selisihBesar = ShiftKasCalculator.hitungRekonsiliasi(
        modalAwal: 300000,
        penjualanTunai: 450000,
        pengeluaranDariLaci: 50000,
        kasFisik: 694000, // selisih -6.000 (> 5.000, wajib keterangan!)
      );
      expect(selisihBesar.selisih, -6000);
      expect(selisihBesar.wajibKeterangan, isTrue);
    });
  });
}
