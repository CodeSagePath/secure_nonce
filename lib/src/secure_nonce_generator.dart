import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

/// Generates cryptographically secure random nonces.
///
/// Uses [Random.secure] internally.
final class SecureNonce {
  final Random _random;

  static const _hexAlphabet = '0123456789abcdef';
  static const _alphanumeric =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';

  /// Creates a nonce generator.
  ///
  /// For cryptographic use, prefer the default, which uses [Random.secure].
  /// Providing a custom [random] is intended for testing or specialized use
  /// cases.
  SecureNonce({Random? random}) : _random = random ?? Random.secure();

  static void _validateLength(int length) {
    if (length < 1) {
      throw ArgumentError.value(length, 'length', 'must be at least 1');
    }
  }

  /// Returns a hex string from [length] random bytes.
  ///
  /// The output will be `length * 2` characters.
  String generate(int length) {
    _validateLength(length);
    final bytes = generateBytes(length);
    final buffer = StringBuffer();
    for (final byte in bytes) {
      buffer.writeCharCode(_hexAlphabet.codeUnitAt(byte >> 4));
      buffer.writeCharCode(_hexAlphabet.codeUnitAt(byte & 0x0f));
    }
    return buffer.toString();
  }

  /// Returns [length] random bytes.
  Uint8List generateBytes(int length) {
    _validateLength(length);
    final bytes = Uint8List(length);
    for (var i = 0; i < length; i++) {
      bytes[i] = _random.nextInt(256);
    }
    return bytes;
  }

  /// Returns base64-encoded string from [length] random bytes.
  String generateBase64(int length) {
    _validateLength(length);
    return base64Encode(generateBytes(length));
  }

  /// Returns URL-safe base64 from [length] random bytes.
  String generateBase64Url(int length) {
    _validateLength(length);
    return base64Url.encode(generateBytes(length));
  }

  /// Returns an alphanumeric string of exactly [length] characters.
  String generateAlphanumeric(int length) {
    _validateLength(length);
    final buffer = StringBuffer();
    for (var i = 0; i < length; i++) {
      final index = _random.nextInt(_alphanumeric.length);
      buffer.writeCharCode(_alphanumeric.codeUnitAt(index));
    }
    return buffer.toString();
  }
}
