/// Cryptographically secure nonce generator.
///
/// ```dart
/// import 'package:secure_nonce/secure_nonce.dart';
///
/// final nonce = SecureNonce();
/// print(nonce.generate(16)); // 32-char hex string
/// ```
library;

export 'src/secure_nonce_generator.dart';
