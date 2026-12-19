/// Kalkulator harga beli satuan (HPP), harga jual + margin, pembulatan Rp500,
/// dan deteksi kenaikan harga beli sesuai `docs/rencana_teknis.md` Bab 4.
///
/// Seluruh perhitungan memakai aritmetika `int` murni tanpa `double`.
library;

import 'package:apotek_app/core/constants/app_constants.dart';

class HargaCalculator {
  HargaCalculator._();

  /// Membulatkan [nominal] ke kelipatan Rp500 terdekat.
  ///
  /// - Melempar [ArgumentError] jika `nominal < 0`.
  /// - `0` tetap `0`.
  /// - Untuk `nominal > 0`, sisa `>= 250` dibulatkan ke atas dan `< 250` ke bawah,
  ///   tetapi jika hasil pembulatan jatuh ke `0` (`1..249`), dikembalikan `500`
  ///   agar barang berharga beli positif tidak pernah terjual Rp0.
  static int bulatkanKe500(int nominal) {
    if (nominal < 0) {
      throw ArgumentError.value(
        nominal,
        'nominal',
        'Nominal harga tidak boleh negatif',
      );
    }
    if (nominal == 0) return 0;

    const kelipatan = AppConstants.kelipatanPembulatanHarga;
    const setengah = kelipatan ~/ 2;
    final sisa = nominal % kelipatan;
    final hasil = sisa >= setengah
        ? nominal + (kelipatan - sisa)
        : nominal - sisa;

    return hasil == 0 ? kelipatan : hasil;
  }

  /// Menghitung harga beli per satuan dasar (strip) dari harga beli per box
  /// dengan pembulatan integer ke atas (ceiling) agar HPP tidak merugi.
  static int hitungHargaBeliPerSatuan({
    required int hargaBeliPerBox,
    required int isiPerBox,
  }) {
    if (hargaBeliPerBox < 0) {
      throw ArgumentError.value(
        hargaBeliPerBox,
        'hargaBeliPerBox',
        'Harga beli per box tidak boleh negatif',
      );
    }
    if (isiPerBox <= 0) {
      throw ArgumentError.value(
        isiPerBox,
        'isiPerBox',
        'Isi per box harus lebih besar dari 0',
      );
    }

    return (hargaBeliPerBox + isiPerBox - 1) ~/ isiPerBox;
  }

  /// Menghitung harga jual per satuan dasar berdasarkan [hargaBeliPerSatuan]
  /// dan [marginPersen], lalu dibulatkan ke kelipatan Rp500 terdekat.
  static int hitungHargaJual({
    required int hargaBeliPerSatuan,
    required int marginPersen,
  }) {
    if (hargaBeliPerSatuan < 0) {
      throw ArgumentError.value(
        hargaBeliPerSatuan,
        'hargaBeliPerSatuan',
        'Harga beli per satuan tidak boleh negatif',
      );
    }
    if (marginPersen < 0) {
      throw ArgumentError.value(
        marginPersen,
        'marginPersen',
        'Margin persen tidak boleh negatif',
      );
    }
    if (hargaBeliPerSatuan == 0) return 0;

    final mentah = (hargaBeliPerSatuan * (100 + marginPersen) + 50) ~/ 100;
    return bulatkanKe500(mentah);
  }

  /// Mengembalikan `true` apabila produk sudah memiliki harga beli sebelumnya
  /// (`hargaBeliLama > 0`) dan harga beli baru mengalami kenaikan.
  static bool perluCekHarga({
    required int hargaBeliLama,
    required int hargaBeliBaru,
  }) {
    return hargaBeliLama > 0 && hargaBeliBaru > hargaBeliLama;
  }
}
