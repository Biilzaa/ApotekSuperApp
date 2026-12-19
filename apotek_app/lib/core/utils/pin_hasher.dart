/// Utilitas validasi, hashing SHA-256 bersalt, dan verifikasi constant-time
/// untuk PIN pegawai maupun PIN pemilik.
library;

import 'dart:convert';

import 'package:crypto/crypto.dart';

class PinHasher {
  PinHasher._();

  static final RegExp _pinFormatRegex = RegExp(r'^\d{4,6}$');

  /// Memvalidasi apakah [pin] hanya terdiri dari 4 sampai 6 digit angka `0-9`.
  static bool isValidFormat(String pin) => _pinFormatRegex.hasMatch(pin);

  /// Menghasilkan hash SHA-256 hex lowercase dengan format salt:
  /// `'apotek_pin_v1:$outletId:$penggunaId:$pin'`.
  ///
  /// Melempar [ArgumentError] jika format [pin] tidak valid atau
  /// [penggunaId]/[outletId] kosong.
  static String hashPin({
    required String pin,
    required String penggunaId,
    required String outletId,
  }) {
    if (!isValidFormat(pin)) {
      throw ArgumentError.value(
        pin,
        'pin',
        'PIN wajib terdiri dari 4 sampai 6 digit angka',
      );
    }
    if (penggunaId.trim().isEmpty) {
      throw ArgumentError.value(
        penggunaId,
        'penggunaId',
        'penggunaId tidak boleh kosong',
      );
    }
    if (outletId.trim().isEmpty) {
      throw ArgumentError.value(
        outletId,
        'outletId',
        'outletId tidak boleh kosong',
      );
    }

    final payload = 'apotek_pin_v1:$outletId:$penggunaId:$pin';
    return sha256.convert(utf8.encode(payload)).toString().toLowerCase();
  }

  /// Memverifikasi [inputPin] terhadap [expectedHash] secara constant-time.
  ///
  /// Mengembalikan `false` tanpa melempar error jika format [inputPin] tidak valid
  /// atau parameter konteks kosong.
  static bool verifyPin({
    required String inputPin,
    required String expectedHash,
    required String penggunaId,
    required String outletId,
  }) {
    if (!isValidFormat(inputPin) ||
        expectedHash.isEmpty ||
        penggunaId.trim().isEmpty ||
        outletId.trim().isEmpty) {
      return false;
    }

    final actualHash = hashPin(
      pin: inputPin,
      penggunaId: penggunaId,
      outletId: outletId,
    );
    return _constantTimeEquals(actualHash, expectedHash);
  }

  static bool _constantTimeEquals(String a, String b) {
    var diff = a.length ^ b.length;
    final maxLen = a.length > b.length ? a.length : b.length;
    for (var i = 0; i < maxLen; i++) {
      final unitA = i < a.length ? a.codeUnitAt(i) : 0;
      final unitB = i < b.length ? b.codeUnitAt(i) : 0;
      diff |= unitA ^ unitB;
    }
    return diff == 0;
  }
}
