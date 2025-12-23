// ignore_for_file: avoid_print

import 'package:secure_nonce/secure_nonce.dart';

void main() {
  final nonce = SecureNonce();

  print('=== Secure Nonce Generator Examples ===\n');

  // Generate hex nonces of different lengths
  print('Hex Nonces:');
  print('  8 bytes (16 chars):  ${nonce.generate(8)}');
  print('  16 bytes (32 chars): ${nonce.generate(16)}');
  print('  32 bytes (64 chars): ${nonce.generate(32)}');
  print('');

  // Generate raw bytes
  print('Raw Bytes:');
  final bytes = nonce.generateBytes(16);
  print('  16 bytes: $bytes');
  print('');

  // Generate base64 nonces
  print('Base64 Nonces:');
  print('  16 bytes: ${nonce.generateBase64(16)}');
  print('  24 bytes: ${nonce.generateBase64(24)}');
  print('');

  // Generate URL-safe base64 nonces
  print('URL-safe Base64 Nonces:');
  print('  16 bytes: ${nonce.generateBase64Url(16)}');
  print('  24 bytes: ${nonce.generateBase64Url(24)}');
  print('');

  // Generate alphanumeric nonces
  print('Alphanumeric Nonces:');
  print('  12 chars: ${nonce.generateAlphanumeric(12)}');
  print('  24 chars: ${nonce.generateAlphanumeric(24)}');
  print('  32 chars: ${nonce.generateAlphanumeric(32)}');
  print('');

  // Demonstrate uniqueness
  print('Uniqueness Demonstration (5 hex nonces of 16 bytes):');
  for (var i = 1; i <= 5; i++) {
    print('  $i: ${nonce.generate(16)}');
  }
}
