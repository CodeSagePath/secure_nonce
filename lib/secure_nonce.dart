/// A cryptographically secure nonce generator for Dart.
///
/// This library provides [SecureNonce], a class for generating
/// cryptographically secure random nonces in various formats.
///
/// Example:
/// ```dart
/// import 'package:secure_nonce/secure_nonce.dart';
///
/// void main() {
///   final nonce = SecureNonce();
///
///   // Generate a 16-byte hex nonce (32 characters)
///   print(nonce.generate(16));
///
///   // Generate base64-encoded nonce
///   print(nonce.generateBase64(32));
///
///   // Generate alphanumeric nonce
///   print(nonce.generateAlphanumeric(24));
/// }
/// ```

export 'src/secure_nonce_generator.dart';
