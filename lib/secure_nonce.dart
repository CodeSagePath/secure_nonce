/// Cryptographically secure nonce generator.
///
/// ```dart
/// import 'package:secure_nonce/secure_nonce.dart';
///
/// final nonce = SecureNonce();
/// print(nonce.generate(16)); // 32-char hex string
/// ```
///
/// For testing, you can inject a custom [Random]:
///
/// ```dart
/// import 'dart:math';
/// import 'package:secure_nonce/secure_nonce.dart';
///
/// final nonce = SecureNonce(random: Random(1));
/// ```
library;

export 'src/secure_nonce_generator.dart';
