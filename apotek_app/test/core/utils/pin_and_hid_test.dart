import 'dart:convert';

import 'package:apotek_app/core/utils/barcode_hid_buffer.dart';
import 'package:apotek_app/core/utils/pin_hasher.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PinHasher.isValidFormat', () {
    test('menerima PIN 4 sampai 6 digit angka', () {
      expect(PinHasher.isValidFormat('1234'), isTrue);
      expect(PinHasher.isValidFormat('00000'), isTrue);
      expect(PinHasher.isValidFormat('987654'), isTrue);
    });

    test('menolak panjang di luar 4..6 atau karakter non-digit', () {
      expect(PinHasher.isValidFormat(''), isFalse);
      expect(PinHasher.isValidFormat('123'), isFalse);
      expect(PinHasher.isValidFormat('1234567'), isFalse);
      expect(PinHasher.isValidFormat('12a4'), isFalse);
      expect(PinHasher.isValidFormat('12 34'), isFalse);
      expect(PinHasher.isValidFormat(' 1234'), isFalse);
      expect(PinHasher.isValidFormat('1234\n'), isFalse);
      expect(PinHasher.isValidFormat('-1234'), isFalse);
    });
  });

  group('PinHasher.hashPin & verifyPin', () {
    const outletId = '11111111-1111-4111-8111-111111111111';
    const penggunaId = '22222222-2222-4222-8222-222222222222';
    const pin = '123456';

    test('menghasilkan SHA-256 hex lowercase dengan format salt apotek_pin_v1:<outletId>:<penggunaId>:<pin>', () {
      final expectedDigest = sha256
          .convert(utf8.encode('apotek_pin_v1:$outletId:$penggunaId:$pin'))
          .toString();

      final hash = PinHasher.hashPin(
        pin: pin,
        penggunaId: penggunaId,
        outletId: outletId,
      );

      expect(hash, expectedDigest);
      expect(hash.length, 64);
      expect(hash, equals(hash.toLowerCase()));
    });

    test('menghasilkan hash berbeda bila outletId atau penggunaId berbeda (isolasi salt)', () {
      final hashA = PinHasher.hashPin(
        pin: pin,
        penggunaId: penggunaId,
        outletId: outletId,
      );
      final hashDifferentUser = PinHasher.hashPin(
        pin: pin,
        penggunaId: '33333333-3333-4333-8333-333333333333',
        outletId: outletId,
      );
      final hashDifferentOutlet = PinHasher.hashPin(
        pin: pin,
        penggunaId: penggunaId,
        outletId: '44444444-4444-4444-8444-444444444444',
      );

      expect(hashA, isNot(equals(hashDifferentUser)));
      expect(hashA, isNot(equals(hashDifferentOutlet)));
    });

    test('melempar ArgumentError bila format PIN salah atau ID kosong/whitespace', () {
      expect(
        () => PinHasher.hashPin(
          pin: '12',
          penggunaId: penggunaId,
          outletId: outletId,
        ),
        throwsArgumentError,
      );
      expect(
        () => PinHasher.hashPin(
          pin: '12ab',
          penggunaId: penggunaId,
          outletId: outletId,
        ),
        throwsArgumentError,
      );
      expect(
        () => PinHasher.hashPin(
          pin: pin,
          penggunaId: '   ',
          outletId: outletId,
        ),
        throwsArgumentError,
      );
      expect(
        () => PinHasher.hashPin(
          pin: pin,
          penggunaId: penggunaId,
          outletId: '',
        ),
        throwsArgumentError,
      );
    });

    test('verifyPin memvalidasi PIN benar dan menolak PIN salah atau format tidak valid tanpa throw', () {
      final storedHash = PinHasher.hashPin(
        pin: pin,
        penggunaId: penggunaId,
        outletId: outletId,
      );

      expect(
        PinHasher.verifyPin(
          inputPin: pin,
          expectedHash: storedHash,
          penggunaId: penggunaId,
          outletId: outletId,
        ),
        isTrue,
      );

      // PIN salah tetapi format valid
      expect(
        PinHasher.verifyPin(
          inputPin: '654321',
          expectedHash: storedHash,
          penggunaId: penggunaId,
          outletId: outletId,
        ),
        isFalse,
      );

      // Format PIN tidak valid -> false tanpa throw
      expect(
        PinHasher.verifyPin(
          inputPin: 'abc',
          expectedHash: storedHash,
          penggunaId: penggunaId,
          outletId: outletId,
        ),
        isFalse,
      );
      expect(
        PinHasher.verifyPin(
          inputPin: '',
          expectedHash: storedHash,
          penggunaId: penggunaId,
          outletId: outletId,
        ),
        isFalse,
      );

      // Pengguna/outlet berbeda atau expectedHash rusak/berbeda panjang -> false
      expect(
        PinHasher.verifyPin(
          inputPin: pin,
          expectedHash: storedHash,
          penggunaId: '99999999-9999-4999-8999-999999999999',
          outletId: outletId,
        ),
        isFalse,
      );
      expect(
        PinHasher.verifyPin(
          inputPin: pin,
          expectedHash: storedHash.substring(0, 60),
          penggunaId: penggunaId,
          outletId: outletId,
        ),
        isFalse,
      );
    });
  });

  group('BarcodeHidBuffer', () {
    final baseTime = DateTime.utc(2026, 12, 16, 8, 0, 0);

    test('mengembalikan barcode bersih saat diketik cepat (<= 65ms) dan diakhiri submit', () {
      final buffer = BarcodeHidBuffer();
      const raw = ' 8999909001234 ';
      var t = baseTime;

      for (final rune in raw.runes) {
        buffer.feedCharacter(String.fromCharCode(rune), timestamp: t);
        t = t.add(const Duration(milliseconds: 12));
      }

      final result = buffer.submit(timestamp: t);
      expect(result, '8999909001234');

      // Buffer harus bersih setelah submit sehingga submit berikutnya null
      expect(
        buffer.submit(timestamp: t.add(const Duration(milliseconds: 5))),
        isNull,
      );
    });

    test('menerima tepat di batas maxInterKeyGap (65ms)', () {
      final buffer = BarcodeHidBuffer();
      var t = baseTime;

      for (final ch in <String>['A', 'B', 'C', 'D']) {
        buffer.feedCharacter(ch, timestamp: t);
        t = t.add(const Duration(milliseconds: 65));
      }

      expect(buffer.submit(timestamp: t), 'ABCD');
    });

    test('mereset buffer lama saat jeda antar tombol melebihi maxInterKeyGap (ketikan manual manusia)', () {
      final buffer = BarcodeHidBuffer();

      // Manusia mengetik lambat (200ms per huruf)
      buffer.feedCharacter('p', timestamp: baseTime);
      buffer.feedCharacter(
        'a',
        timestamp: baseTime.add(const Duration(milliseconds: 200)),
      );
      buffer.feedCharacter(
        'r',
        timestamp: baseTime.add(const Duration(milliseconds: 400)),
      );
      buffer.feedCharacter(
        'a',
        timestamp: baseTime.add(const Duration(milliseconds: 600)),
      );

      final result = buffer.submit(
        timestamp: baseTime.add(const Duration(milliseconds: 800)),
      );
      expect(result, isNull);
    });

    test('membuang sisa ketikan manual lama ketika scanner Bluetooth tiba-tiba menembakkan barcode cepat', () {
      final buffer = BarcodeHidBuffer();

      // Ketikan manual sebelumnya tertinggal di buffer
      buffer.feedCharacter('x', timestamp: baseTime);

      // 500ms kemudian scanner menembak kode obat internal
      var t = baseTime.add(const Duration(milliseconds: 500));
      for (final rune in 'APT-261216-0001'.runes) {
        buffer.feedCharacter(String.fromCharCode(rune), timestamp: t);
        t = t.add(const Duration(milliseconds: 8));
      }

      expect(buffer.submit(timestamp: t), 'APT-261216-0001');
    });

    test('mengembalikan null dan mereset buffer jika panjang < minLength atau jeda ke Enter terlalu lama', () {
      final buffer = BarcodeHidBuffer();

      // Panjang hanya 3 (< minLength 4) meski cepat
      buffer.feedCharacter('1', timestamp: baseTime);
      buffer.feedCharacter(
        '2',
        timestamp: baseTime.add(const Duration(milliseconds: 10)),
      );
      buffer.feedCharacter(
        '3',
        timestamp: baseTime.add(const Duration(milliseconds: 20)),
      );
      expect(
        buffer.submit(timestamp: baseTime.add(const Duration(milliseconds: 30))),
        isNull,
      );

      // Panjang >= 4 dan antar huruf cepat, tapi jeda ke Enter 100ms (> 65ms)
      var t = baseTime.add(const Duration(seconds: 1));
      for (final ch in <String>['8', '9', '9', '1', '2']) {
        buffer.feedCharacter(ch, timestamp: t);
        t = t.add(const Duration(milliseconds: 10));
      }
      expect(
        buffer.submit(timestamp: t.add(const Duration(milliseconds: 90))),
        isNull,
      );

      // Hanya spasi >= 4 karakter -> setelah trim kosong (< minLength) -> null
      var tSpace = baseTime.add(const Duration(seconds: 2));
      for (var i = 0; i < 5; i++) {
        buffer.feedCharacter(' ', timestamp: tSpace);
        tSpace = tSpace.add(const Duration(milliseconds: 5));
      }
      expect(buffer.submit(timestamp: tSpace), isNull);
    });

    test('generateInternalCode membentuk kode barcode internal rapi APT-YYMMDD-NNNN', () {
      expect(
        BarcodeHidBuffer.generateInternalCode(
          now: DateTime(2026, 12, 16),
          sequence: 1,
        ),
        'APT-261216-0001',
      );
      expect(
        BarcodeHidBuffer.generateInternalCode(
          now: DateTime(2027, 1, 5),
          sequence: 42,
        ),
        'APT-270105-0042',
      );
      expect(
        BarcodeHidBuffer.generateInternalCode(
          now: DateTime(2026, 12, 16),
          sequence: 12345,
        ),
        'APT-261216-12345',
      );
      expect(
        () => BarcodeHidBuffer.generateInternalCode(
          now: DateTime(2026, 12, 16),
          sequence: 0,
        ),
        throwsArgumentError,
      );
    });
  });
}
