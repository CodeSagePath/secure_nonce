import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:secure_nonce/secure_nonce.dart';
import 'package:test/test.dart';

final class _SequenceRandom implements Random {
  final List<int> _ints;
  var _index = 0;

  _SequenceRandom(this._ints);

  @override
  bool nextBool() => throw UnimplementedError();

  @override
  double nextDouble() => throw UnimplementedError();

  @override
  int nextInt(int max) {
    if (_index >= _ints.length) {
      throw StateError('SequenceRandom exhausted');
    }
    final value = _ints[_index++];
    if (value < 0 || value >= max) {
      throw StateError(
        'SequenceRandom value out of range: $value for max=$max',
      );
    }
    return value;
  }
}

void main() {
  group('SecureNonce', () {
    late SecureNonce nonce;

    setUp(() {
      nonce = SecureNonce();
    });

    test('can use an injected Random', () {
      final injected = _SequenceRandom([0, 1, 255]);
      final injectedNonce = SecureNonce(random: injected);
      expect(
        injectedNonce.generateBytes(3),
        equals(Uint8List.fromList([0, 1, 255])),
      );
    });

    group('generate (hex)', () {
      test('matches bytes-to-hex encoding', () {
        final injected = _SequenceRandom([0, 1, 16, 255]);
        final injectedNonce = SecureNonce(random: injected);
        expect(injectedNonce.generate(4), equals('000110ff'));
      });

      test('generates hex string of correct length', () {
        expect(nonce.generate(8).length, equals(16));
        expect(nonce.generate(16).length, equals(32));
        expect(nonce.generate(32).length, equals(64));
      });

      test('generates valid hex characters only', () {
        final hex = nonce.generate(32);
        expect(hex, matches(RegExp(r'^[0-9a-f]+$')));
      });

      test('generates unique values', () {
        final nonces = List.generate(100, (_) => nonce.generate(16));
        final uniqueNonces = nonces.toSet();
        expect(uniqueNonces.length, equals(100));
      });

      test('throws on invalid length', () {
        expect(() => nonce.generate(0), throwsArgumentError);
        expect(() => nonce.generate(-1), throwsArgumentError);
      });
    });

    group('generateBytes', () {
      test('generates bytes of correct length', () {
        expect(nonce.generateBytes(8).length, equals(8));
        expect(nonce.generateBytes(16).length, equals(16));
        expect(nonce.generateBytes(32).length, equals(32));
      });

      test('returns Uint8List', () {
        expect(nonce.generateBytes(16), isA<Uint8List>());
      });

      test('generates unique values', () {
        final bytesList = List.generate(
          100,
          (_) => nonce.generateBytes(16).toString(),
        );
        final uniqueBytes = bytesList.toSet();
        expect(uniqueBytes.length, equals(100));
      });

      test('throws on invalid length', () {
        expect(() => nonce.generateBytes(0), throwsArgumentError);
        expect(() => nonce.generateBytes(-1), throwsArgumentError);
      });
    });

    group('generateBase64', () {
      test('generates valid base64 string', () {
        final b64 = nonce.generateBase64(24);
        expect(() => base64Decode(b64), returnsNormally);
      });

      test('decoded base64 has correct byte length', () {
        final b64 = nonce.generateBase64(24);
        final decoded = base64Decode(b64);
        expect(decoded.length, equals(24));
      });

      test('generates unique values', () {
        final nonces = List.generate(100, (_) => nonce.generateBase64(16));
        final uniqueNonces = nonces.toSet();
        expect(uniqueNonces.length, equals(100));
      });

      test('throws on invalid length', () {
        expect(() => nonce.generateBase64(0), throwsArgumentError);
        expect(() => nonce.generateBase64(-1), throwsArgumentError);
      });
    });

    group('generateBase64Url', () {
      test('generates URL-safe base64 string', () {
        final b64 = nonce.generateBase64Url(24);
        // URL-safe base64 should not contain + or /
        expect(b64, isNot(contains('+')));
        expect(b64, isNot(contains('/')));
      });

      test('generates valid base64url that can be decoded', () {
        final b64 = nonce.generateBase64Url(24);
        expect(() => base64Url.decode(b64), returnsNormally);
      });

      test('decoded base64url has correct byte length', () {
        final b64 = nonce.generateBase64Url(24);
        final decoded = base64Url.decode(b64);
        expect(decoded.length, equals(24));
      });

      test('throws on invalid length', () {
        expect(() => nonce.generateBase64Url(0), throwsArgumentError);
        expect(() => nonce.generateBase64Url(-1), throwsArgumentError);
      });
    });

    group('generateAlphanumeric', () {
      test('can be driven by injected Random', () {
        final injected = _SequenceRandom([0, 61]);
        final injectedNonce = SecureNonce(random: injected);
        expect(injectedNonce.generateAlphanumeric(2), equals('A9'));
      });

      test('generates string of exact length', () {
        expect(nonce.generateAlphanumeric(12).length, equals(12));
        expect(nonce.generateAlphanumeric(24).length, equals(24));
        expect(nonce.generateAlphanumeric(32).length, equals(32));
      });

      test('contains only alphanumeric characters', () {
        final alphanumeric = nonce.generateAlphanumeric(100);
        expect(alphanumeric, matches(RegExp(r'^[A-Za-z0-9]+$')));
      });

      test('generates unique values', () {
        final nonces = List.generate(
          100,
          (_) => nonce.generateAlphanumeric(16),
        );
        final uniqueNonces = nonces.toSet();
        expect(uniqueNonces.length, equals(100));
      });

      test('throws on invalid length', () {
        expect(() => nonce.generateAlphanumeric(0), throwsArgumentError);
        expect(() => nonce.generateAlphanumeric(-1), throwsArgumentError);
      });
    });

    group('edge cases', () {
      test('generates minimum length nonces (1 byte)', () {
        expect(nonce.generate(1).length, equals(2));
        expect(nonce.generateBytes(1).length, equals(1));
        expect(nonce.generateAlphanumeric(1).length, equals(1));
      });

      test('generates large nonces', () {
        final largeHex = nonce.generate(1024);
        expect(largeHex.length, equals(2048));

        final largeBytes = nonce.generateBytes(1024);
        expect(largeBytes.length, equals(1024));

        final largeAlphanumeric = nonce.generateAlphanumeric(1024);
        expect(largeAlphanumeric.length, equals(1024));
      });
    });
  });
}
