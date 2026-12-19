import 'package:apotek_app/core/utils/harga_calculator.dart';
import 'package:apotek_app/core/utils/rupiah_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RupiahUtils.format', () {
    test('memformat nominal nol, ratusan, ribuan, dan jutaan dengan simbol Rp', () {
      expect(RupiahUtils.format(0), 'Rp0');
      expect(RupiahUtils.format(500), 'Rp500');
      expect(RupiahUtils.format(4500), 'Rp4.500');
      expect(RupiahUtils.format(300000), 'Rp300.000');
      expect(RupiahUtils.format(4235000), 'Rp4.235.000');
      expect(RupiahUtils.format(1234567890), 'Rp1.234.567.890');
    });

    test('memformat nominal negatif dengan tanda minus di depan simbol Rp', () {
      expect(RupiahUtils.format(-500), '-Rp500');
      expect(RupiahUtils.format(-15000), '-Rp15.000');
      expect(RupiahUtils.format(-1250000), '-Rp1.250.000');
    });

    test('memformat tanpa simbol Rp saat pakaiSimbol bernilai false', () {
      expect(RupiahUtils.format(0, pakaiSimbol: false), '0');
      expect(RupiahUtils.format(4500, pakaiSimbol: false), '4.500');
      expect(RupiahUtils.format(4235000, pakaiSimbol: false), '4.235.000');
      expect(RupiahUtils.format(-15000, pakaiSimbol: false), '-15.000');
    });
  });

  group('RupiahUtils.tryParseDigits & parseDigits', () {
    test('mengekstrak digit dari teks berformat rupiah', () {
      expect(RupiahUtils.tryParseDigits('Rp 53.500'), 53500);
      expect(RupiahUtils.parseDigits('Rp 53.500'), 53500);
      expect(RupiahUtils.tryParseDigits('Rp4.235.000'), 4235000);
      expect(RupiahUtils.parseDigits('Rp0'), 0);
      expect(RupiahUtils.tryParseDigits('00750'), 750);
    });

    test('menangani string kosong atau tanpa digit sesuai kontrak tryParse vs parse', () {
      expect(RupiahUtils.tryParseDigits(''), isNull);
      expect(RupiahUtils.tryParseDigits('   '), isNull);
      expect(RupiahUtils.tryParseDigits('Rp '), isNull);

      expect(RupiahUtils.parseDigits(''), 0);
      expect(RupiahUtils.parseDigits('   '), 0);
      expect(RupiahUtils.parseDigits('Rp '), 0);
    });

    test('menolak tanda negatif secara default (allowNegative: false)', () {
      expect(RupiahUtils.tryParseDigits('-15.000'), isNull);
      expect(RupiahUtils.tryParseDigits('-Rp15.000'), isNull);
      expect(RupiahUtils.tryParseDigits('Rp -15.000'), isNull);

      expect(() => RupiahUtils.parseDigits('-15.000'), throwsFormatException);
      expect(() => RupiahUtils.parseDigits('-Rp15.000'), throwsFormatException);
      expect(() => RupiahUtils.parseDigits('Rp -15.000'), throwsFormatException);
    });

    test('menerima tanda negatif yang valid hanya jika allowNegative: true', () {
      expect(RupiahUtils.tryParseDigits('-15.000', allowNegative: true), -15000);
      expect(RupiahUtils.tryParseDigits('-Rp 15.000', allowNegative: true), -15000);
      expect(RupiahUtils.tryParseDigits('Rp -15.000', allowNegative: true), -15000);
      expect(RupiahUtils.parseDigits('-15.000', allowNegative: true), -15000);
      expect(RupiahUtils.parseDigits('-0', allowNegative: true), 0);

      // Tanda minus tanpa digit atau posisi minus tidak valid tetap ditolak
      expect(RupiahUtils.tryParseDigits('-', allowNegative: true), isNull);
      expect(RupiahUtils.tryParseDigits('15-000', allowNegative: true), isNull);
      expect(RupiahUtils.tryParseDigits('--15000', allowNegative: true), isNull);
      expect(
        () => RupiahUtils.parseDigits('15-000', allowNegative: true),
        throwsFormatException,
      );
    });

    test('menolak angka yang melampaui batas int 64-bit', () {
      const overflowRaw = 'Rp 99.999.999.999.999.999.999.999';
      expect(RupiahUtils.tryParseDigits(overflowRaw), isNull);
      expect(() => RupiahUtils.parseDigits(overflowRaw), throwsFormatException);
    });
  });

  group('HargaCalculator.bulatkanKe500', () {
    test('melempar ArgumentError untuk nominal negatif', () {
      expect(() => HargaCalculator.bulatkanKe500(-1), throwsArgumentError);
      expect(() => HargaCalculator.bulatkanKe500(-500), throwsArgumentError);
    });

    test('mengembalikan 0 jika nominal adalah 0', () {
      expect(HargaCalculator.bulatkanKe500(0), 0);
    });

    test('menjaga nominal positif kecil (1..249) tetap minimal Rp500 agar tidak terjual Rp0', () {
      expect(HargaCalculator.bulatkanKe500(1), 500);
      expect(HargaCalculator.bulatkanKe500(120), 500);
      expect(HargaCalculator.bulatkanKe500(249), 500);
    });

    test('membulatkan ke kelipatan 500 terdekat (sisa >= 250 naik, < 250 turun)', () {
      expect(HargaCalculator.bulatkanKe500(250), 500);
      expect(HargaCalculator.bulatkanKe500(499), 500);
      expect(HargaCalculator.bulatkanKe500(500), 500);
      expect(HargaCalculator.bulatkanKe500(501), 500);
      expect(HargaCalculator.bulatkanKe500(749), 500);
      expect(HargaCalculator.bulatkanKe500(750), 1000);
      expect(HargaCalculator.bulatkanKe500(1249), 1000);
      expect(HargaCalculator.bulatkanKe500(1250), 1500);
      expect(HargaCalculator.bulatkanKe500(4025), 4000);
      expect(HargaCalculator.bulatkanKe500(4370), 4500);
    });
  });

  group('HargaCalculator.hitungHargaBeliPerSatuan', () {
    test('melempar ArgumentError jika hargaBeliPerBox < 0 atau isiPerBox <= 0', () {
      expect(
        () => HargaCalculator.hitungHargaBeliPerSatuan(
          hargaBeliPerBox: -1000,
          isiPerBox: 10,
        ),
        throwsArgumentError,
      );
      expect(
        () => HargaCalculator.hitungHargaBeliPerSatuan(
          hargaBeliPerBox: 10000,
          isiPerBox: 0,
        ),
        throwsArgumentError,
      );
      expect(
        () => HargaCalculator.hitungHargaBeliPerSatuan(
          hargaBeliPerBox: 10000,
          isiPerBox: -5,
        ),
        throwsArgumentError,
      );
    });

    test('membagi habis dan membulatkan ke atas (ceiling) untuk pembagian tidak habis', () {
      expect(
        HargaCalculator.hitungHargaBeliPerSatuan(
          hargaBeliPerBox: 0,
          isiPerBox: 10,
        ),
        0,
      );
      expect(
        HargaCalculator.hitungHargaBeliPerSatuan(
          hargaBeliPerBox: 35000,
          isiPerBox: 10,
        ),
        3500,
      );
      // 10.000 / 3 = 3333,33... -> wajib 3334 agar HPP tidak merugi
      expect(
        HargaCalculator.hitungHargaBeliPerSatuan(
          hargaBeliPerBox: 10000,
          isiPerBox: 3,
        ),
        3334,
      );
      // 25.001 / 5 = 5000,2 -> wajib 5001
      expect(
        HargaCalculator.hitungHargaBeliPerSatuan(
          hargaBeliPerBox: 25001,
          isiPerBox: 5,
        ),
        5001,
      );
    });
  });

  group('HargaCalculator.hitungHargaJual', () {
    test('melempar ArgumentError jika hargaBeliPerSatuan < 0 atau marginPersen < 0', () {
      expect(
        () => HargaCalculator.hitungHargaJual(
          hargaBeliPerSatuan: -1,
          marginPersen: 15,
        ),
        throwsArgumentError,
      );
      expect(
        () => HargaCalculator.hitungHargaJual(
          hargaBeliPerSatuan: 3500,
          marginPersen: -1,
        ),
        throwsArgumentError,
      );
    });

    test('mengembalikan 0 jika hargaBeliPerSatuan == 0', () {
      expect(
        HargaCalculator.hitungHargaJual(
          hargaBeliPerSatuan: 0,
          marginPersen: 20,
        ),
        0,
      );
    });

    test('menghitung harga jual sesuai margin golongan secara integer dan membulatkan ke Rp500', () {
      // Obat bebas (15%): 3500 * 115 / 100 = 4025 -> 4000
      expect(
        HargaCalculator.hitungHargaJual(
          hargaBeliPerSatuan: 3500,
          marginPersen: 15,
        ),
        4000,
      );
      // Obat bebas (15%): 3800 * 115 / 100 = 4370 -> 4500
      expect(
        HargaCalculator.hitungHargaJual(
          hargaBeliPerSatuan: 3800,
          marginPersen: 15,
        ),
        4500,
      );
      // Obat keras (20%): 10000 * 120 / 100 = 12000 -> 12000
      expect(
        HargaCalculator.hitungHargaJual(
          hargaBeliPerSatuan: 10000,
          marginPersen: 20,
        ),
        12000,
      );
      // Suplemen/Alkes (25%): 11000 * 125 / 100 = 13750 -> 14000
      expect(
        HargaCalculator.hitungHargaJual(
          hargaBeliPerSatuan: 11000,
          marginPersen: 25,
        ),
        14000,
      );
      // Barang murah Rp100 + margin 15% = 115 -> minimal Rp500 (tidak boleh Rp0)
      expect(
        HargaCalculator.hitungHargaJual(
          hargaBeliPerSatuan: 100,
          marginPersen: 15,
        ),
        500,
      );
      // Presisi half-up integer mentah: 2170 * 115 = 249550 -> (249550 + 50) ~/ 100 = 2496 -> 2500
      // Kasus batas tepat di 250 sesudah pembulatan sen: 217 * 115 = 24955 -> (24955 + 50) ~/ 100 = 250 -> 500
      expect(
        HargaCalculator.hitungHargaJual(
          hargaBeliPerSatuan: 652,
          marginPersen: 15,
        ),
        // 652 * 115 = 74980 -> (74980 + 50) ~/ 100 = 750 -> bulatkanKe500(750) = 1000
        1000,
      );
    });
  });

  group('HargaCalculator.perluCekHarga', () {
    test('mengembalikan true hanya bila hargaBeliLama > 0 dan hargaBeliBaru naik', () {
      expect(
        HargaCalculator.perluCekHarga(hargaBeliLama: 3500, hargaBeliBaru: 3800),
        isTrue,
      );
      expect(
        HargaCalculator.perluCekHarga(hargaBeliLama: 3500, hargaBeliBaru: 3500),
        isFalse,
      );
      expect(
        HargaCalculator.perluCekHarga(hargaBeliLama: 3500, hargaBeliBaru: 3200),
        isFalse,
      );
      // Produk baru belum punya harga beli lama (0) -> tidak perlu peringatan kenaikan harga
      expect(
        HargaCalculator.perluCekHarga(hargaBeliLama: 0, hargaBeliBaru: 3500),
        isFalse,
      );
    });
  });
}
