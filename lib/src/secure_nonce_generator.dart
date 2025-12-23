import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

/// A cryptographically secure nonce generator.
///
/// Uses [Random.secure] to generate cryptographically secure random numbers,
/// which sources entropy from the operating system's cryptographic random
/// number generator.
///
/// Example:
/// ```dart
/// final nonce = SecureNonce();
///
/// // Generate a 16-byte nonce as hex string (32 characters)
/// final hexNonce = nonce.generate(16);
///
/// // Generate raw bytes
/// final bytes = nonce.generateBytes(32);
///
/// // Generate base64-encoded nonce
/// final base64Nonce = nonce.generateBase64(24);
///
/// // Generate alphanumeric nonce
/// final alphanumericNonce = nonce.generateAlphanumeric(16);
/// ```
class SecureNonce {
  /// The cryptographically secure random number generator.
  final Random _random;

  /// Characters used for alphanumeric nonce generation.
  static const String _alphanumericChars =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';

  /// Creates a new [SecureNonce] instance.
  ///
  /// Uses [Random.secure] for cryptographically secure random number
  /// generation.
  SecureNonce() : _random = Random.secure();

  /// Generates a cryptographically secure nonce as a hexadecimal string.
  ///
  /// [length] specifies the number of random bytes to generate.
  /// The resulting hex string will be `length * 2` characters long.
  ///
  /// Example:
  /// ```dart
  /// final nonce = SecureNonce();
  /// final hex = nonce.generate(16); // 32 character hex string
  /// print(hex); // e.g., "a1b2c3d4e5f67890a1b2c3d4e5f67890"
  /// ```
  ///
  /// Throws [ArgumentError] if [length] is less than 1.
  String generate(int length) {
    if (length < 1) {
      throw ArgumentError.value(length, 'length', 'must be at least 1');
    }
    final bytes = generateBytes(length);
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Generates cryptographically secure random bytes.
  ///
  /// [length] specifies the number of random bytes to generate.
  ///
  /// Example:
  /// ```dart
  /// final nonce = SecureNonce();
  /// final bytes = nonce.generateBytes(32);
  /// print(bytes.length); // 32
  /// ```
  ///
  /// Throws [ArgumentError] if [length] is less than 1.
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

  /// Generates a cryptographically secure nonce as a base64 string.
  ///
  /// [length] specifies the number of random bytes to generate before
  /// base64 encoding. The resulting string length will be approximately
  /// `(length * 4 / 3)` characters, rounded up to a multiple of 4.
  ///
  /// Example:
  /// ```dart
  /// final nonce = SecureNonce();
  /// final b64 = nonce.generateBase64(24);
  /// print(b64); // e.g., "K9Wp7D3xQm1LnY8vT2HfAaBcDd=="
  /// ```
  ///
  /// Throws [ArgumentError] if [length] is less than 1.
  String generateBase64(int length) {
    if (length < 1) {
      throw ArgumentError.value(length, 'length', 'must be at least 1');
    }
    final bytes = generateBytes(length);
    return base64Encode(bytes);
  }

  /// Generates a cryptographically secure nonce as a URL-safe base64 string.
  ///
  /// Similar to [generateBase64], but uses URL-safe characters
  /// (replaces `+` with `-` and `/` with `_`).
  ///
  /// [length] specifies the number of random bytes to generate before
  /// base64 encoding.
  ///
  /// Example:
  /// ```dart
  /// final nonce = SecureNonce();
  /// final urlSafe = nonce.generateBase64Url(24);
  /// print(urlSafe); // e.g., "K9Wp7D3xQm1LnY8vT2HfAaBcDd=="
  /// ```
  ///
  /// Throws [ArgumentError] if [length] is less than 1.
  String generateBase64Url(int length) {
    if (length < 1) {
      throw ArgumentError.value(length, 'length', 'must be at least 1');
    }
    final bytes = generateBytes(length);
    return base64Url.encode(bytes);
  }

  /// Generates a cryptographically secure alphanumeric nonce.
  ///
  /// [length] specifies the exact length of the output string.
  /// The nonce will contain only uppercase letters (A-Z),
  /// lowercase letters (a-z), and digits (0-9).
  ///
  /// Example:
  /// ```dart
  /// final nonce = SecureNonce();
  /// final alphanumeric = nonce.generateAlphanumeric(16);
  /// print(alphanumeric); // e.g., "Kp7xQm1LnY8vT2Hf"
  /// ```
  ///
  /// Throws [ArgumentError] if [length] is less than 1.
  String generateAlphanumeric(int length) {
    if (length < 1) {
      throw ArgumentError.value(length, 'length', 'must be at least 1');
    }
    final buffer = StringBuffer();
    for (var i = 0; i < length; i++) {
      buffer.write(
          _alphanumericChars[_random.nextInt(_alphanumericChars.length)]);
    }
    return buffer.toString();
  }
}
