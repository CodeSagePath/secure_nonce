import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

/// Generates cryptographically secure random nonces.
///
/// Uses [Random.secure] internally.
class SecureNonce {
  final Random _random;

  static const _alphanumeric =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';

  SecureNonce() : _random = Random.secure();

  /// Returns a hex string from [length] random bytes.
  ///
  /// The output will be `length * 2` characters.
  String generate(int length) {
    if (length < 1) {
      throw ArgumentError.value(length, 'length', 'must be at least 1');
    }
    return generateBytes(length)
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();
  }

  /// Returns [length] random bytes.
  Uint8List generateBytes(int length) {
    if (length < 1) {
      throw ArgumentError.value(length, 'length', 'must be at least 1');
    }
    final bytes = Uint8List(length);
    for (var i = 0; i < length; i++) {
      bytes[i] = _random.nextInt(256);
    }
    return bytes;
  }

  /// Returns base64-encoded string from [length] random bytes.
  String generateBase64(int length) {
    if (length < 1) {
      throw ArgumentError.value(length, 'length', 'must be at least 1');
    }
    return base64Encode(generateBytes(length));
  }

  /// Returns URL-safe base64 from [length] random bytes.
  String generateBase64Url(int length) {
    if (length < 1) {
      throw ArgumentError.value(length, 'length', 'must be at least 1');
    }
    return base64Url.encode(generateBytes(length));
  }

  /// Returns an alphanumeric string of exactly [length] characters.
  String generateAlphanumeric(int length) {
    if (length < 1) {
      throw ArgumentError.value(length, 'length', 'must be at least 1');
    }
    final buffer = StringBuffer();
    for (var i = 0; i < length; i++) {
      buffer.write(_alphanumeric[_random.nextInt(_alphanumeric.length)]);
    }
    return buffer.toString();
  }
}
