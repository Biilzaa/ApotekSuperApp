/// Utilitas format dan ekstraksi nominal Rupiah murni berbasis `int`
/// (tanpa `double` sama sekali sesuai aturan arsitektur Apotek SuperApp).
library;

class RupiahUtils {
  RupiahUtils._();

  static const int _zeroCodeUnit = 0x30;
  static const int _nineCodeUnit = 0x39;
  static const int _asciiMinusCodeUnit = 0x2D;
  static const int _unicodeMinusCodeUnit = 0x2212;

  /// Memformat nominal bulat rupiah dengan pemisah ribuan titik (`.`) tanpa desimal.
  ///
  /// Contoh:
  /// - `0` -> `'Rp0'`
  /// - `4500` -> `'Rp4.500'`
  /// - `-15000` -> `'-Rp15.000'`
  /// - `4500` (`pakaiSimbol: false`) -> `'4.500'`
  static String format(int nominal, {bool pakaiSimbol = true}) {
    final isNegative = nominal < 0;
    final rawDigits = nominal.toString();
    final digits = isNegative ? rawDigits.substring(1) : rawDigits;

    final buffer = StringBuffer();
    if (isNegative) {
      buffer.write('-');
    }
    if (pakaiSimbol) {
      buffer.write('Rp');
    }

    final len = digits.length;
    for (var i = 0; i < len; i++) {
      if (i > 0 && (len - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  /// Mengekstrak angka rupiah dari input pengguna (misal `'Rp 53.500'` -> `53500`).
  ///
  /// Mengembalikan `null` jika tidak ada digit, melampaui batas `int` 64-bit,
  /// atau terdapat tanda negatif ketika [allowNegative] bernilai `false`.
  static int? tryParseDigits(String raw, {bool allowNegative = false}) {
    final scan = _scanDigits(raw);
    if (scan.hasMinus) {
      if (!allowNegative ||
          scan.invalidMinusPosition ||
          scan.digits.isEmpty) {
        return null;
      }
      final parsed = int.tryParse('-${scan.digits}');
      if (parsed == null) return null;
      return parsed == 0 ? 0 : parsed;
    }

    if (scan.digits.isEmpty) return null;
    return int.tryParse(scan.digits);
  }

  /// Mengekstrak angka rupiah dari input pengguna (misal `'Rp 53.500'` -> `53500`,
  /// dan `''` -> `0`).
  ///
  /// Melempar [FormatException] jika terdapat tanda negatif saat [allowNegative]
  /// bernilai `false`, format tanda negatif tidak valid, atau angka melampaui
  /// kapasitas `int` 64-bit.
  static int parseDigits(String raw, {bool allowNegative = false}) {
    final scan = _scanDigits(raw);
    if (scan.hasMinus) {
      if (!allowNegative) {
        throw FormatException(
          'Nominal negatif tidak diizinkan pada input rupiah',
          raw,
        );
      }
      if (scan.invalidMinusPosition || scan.digits.isEmpty) {
        throw FormatException('Format nominal rupiah negatif tidak valid', raw);
      }
      final parsed = int.tryParse('-${scan.digits}');
      if (parsed == null) {
        throw FormatException('Nominal rupiah melampaui batas integer', raw);
      }
      return parsed == 0 ? 0 : parsed;
    }

    if (scan.digits.isEmpty) return 0;

    final parsed = int.tryParse(scan.digits);
    if (parsed == null) {
      throw FormatException('Nominal rupiah melampaui batas integer', raw);
    }
    return parsed;
  }

  static ({String digits, bool hasMinus, bool invalidMinusPosition}) _scanDigits(
    String raw,
  ) {
    final digitsBuffer = StringBuffer();
    var minusCount = 0;
    var minusAfterDigit = false;

    for (final unit in raw.codeUnits) {
      if (unit >= _zeroCodeUnit && unit <= _nineCodeUnit) {
        digitsBuffer.writeCharCode(unit);
      } else if (unit == _asciiMinusCodeUnit || unit == _unicodeMinusCodeUnit) {
        minusCount++;
        if (digitsBuffer.isNotEmpty) {
          minusAfterDigit = true;
        }
      }
    }

    return (
      digits: digitsBuffer.toString(),
      hasMinus: minusCount > 0,
      invalidMinusPosition: minusCount > 1 || minusAfterDigit,
    );
  }
}
