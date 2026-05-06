// ignore_for_file: avoid_print
library;

import 'package:secure_nonce/secure_nonce.dart';

void main() {
  final nonce = SecureNonce();

  print('secure_nonce examples\n');

  // Basic hex nonce - most common use case
  print('Hex nonces:');
  final hex16 = nonce.generate(16);
  final hex32 = nonce.generate(32);
  print('  16 bytes -> ${hex16.length} hex chars: $hex16');
  print('  32 bytes -> ${hex32.length} hex chars: $hex32');
  print('');

  // Raw bytes for crypto operations
  print('Raw bytes (for encryption/hashing):');
  final iv = nonce.generateBytes(16);
  print('  AES IV (16 bytes): $iv');
  print('');

  // Base64 for APIs and headers
  print('Base64 (for headers/cookies):');
  print('  Token (24 bytes): ${nonce.generateBase64(24)}');
  print('');

  // URL-safe base64 - no encoding needed in URLs
  print('URL-safe base64:');
  final token = nonce.generateBase64Url(24);
  print('  https://example.com/verify?token=$token');
  print('');

  // Alphanumeric for user-facing codes
  print('Alphanumeric (human-readable):');
  print('  Invite code: ${nonce.generateAlphanumeric(8)}');
  print('  Order ID: ${nonce.generateAlphanumeric(12)}');
}
