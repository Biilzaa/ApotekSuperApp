/// Penyangga input scanner barcode Bluetooth mode keyboard HID di tablet Android,
/// serta generator kode barcode internal untuk barang tanpa barcode pabrikan.
library;

class BarcodeHidBuffer {
  BarcodeHidBuffer({
    this.maxInterKeyGap = const Duration(milliseconds: 65),
    this.minLength = 4,
  }) {
    if (maxInterKeyGap.isNegative) {
      throw ArgumentError.value(
        maxInterKeyGap,
        'maxInterKeyGap',
        'maxInterKeyGap tidak boleh negatif',
      );
    }
    if (minLength <= 0) {
      throw ArgumentError.value(
        minLength,
        'minLength',
        'minLength harus lebih besar dari 0',
      );
    }
  }

  /// Jeda maksimum antar ketukan karakter dari scanner HID.
  final Duration maxInterKeyGap;

  /// Panjang karakter minimum setelah `trim` agar diakui sebagai barcode valid.
  final int minLength;

  final StringBuffer _buffer = StringBuffer();
  DateTime? _lastKeyTime;

  /// Menambahkan satu karakter cetak dari event keyboard pada [timestamp].
  ///
  /// Bila jeda dari karakter sebelumnya melampaui [maxInterKeyGap], buffer lama
  /// dibuang sehingga ketikan manual manusia tidak tergabung sebagai barcode.
  void feedCharacter(String char, {required DateTime timestamp}) {
    if (char.isEmpty) return;

    if (_lastKeyTime != null) {
      final gap = timestamp.difference(_lastKeyTime!);
      if (gap > maxInterKeyGap || gap.isNegative) {
        _buffer.clear();
      }
    }

    _buffer.write(char);
    _lastKeyTime = timestamp;
  }

  /// Menyelesaikan pembacaan saat tombol `Enter` / `NumpadEnter` ditekan.
  ///
  /// Mengembalikan string barcode bersih (`trim`) bila panjang `>= minLength`
  /// dan jeda dari karakter terakhir ke [timestamp] masih `<= maxInterKeyGap`.
  /// Buffer selalu di-reset setiap kali [submit] dipanggil.
  String? submit({required DateTime timestamp}) {
    final lastTime = _lastKeyTime;
    if (lastTime == null || _buffer.isEmpty) {
      reset();
      return null;
    }

    final gap = timestamp.difference(lastTime);
    final raw = _buffer.toString();
    reset();

    if (gap > maxInterKeyGap || gap.isNegative) {
      return null;
    }

    final cleaned = raw.trim();
    if (cleaned.length < minLength) {
      return null;
    }
    return cleaned;
  }

  /// Mengosongkan isi buffer dan riwayat waktu ketukan terakhir.
  void reset() {
    _buffer.clear();
    _lastKeyTime = null;
  }

  /// Menghasilkan kode barcode internal apotek berformat `'APT-YYMMDD-NNNN'`,
  /// misalnya `'APT-261216-0001'`.
  static String generateInternalCode({
    required DateTime now,
    required int sequence,
  }) {
    if (sequence <= 0) {
      throw ArgumentError.value(
        sequence,
        'sequence',
        'Nomor urut kode barcode internal harus minimal 1',
      );
    }

    final yy = (now.year % 100).toString().padLeft(2, '0');
    final mm = now.month.toString().padLeft(2, '0');
    final dd = now.day.toString().padLeft(2, '0');
    final seq = sequence.toString().padLeft(4, '0');
    return 'APT-$yy$mm$dd-$seq';
  }
}
