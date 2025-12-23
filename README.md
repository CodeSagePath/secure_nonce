# secure_nonce

[![pub package](https://img.shields.io/pub/v/secure_nonce.svg)](https://pub.dev/packages/secure_nonce)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)

A cryptographically secure nonce generator for Dart. Generate random nonces as hex, bytes, base64, or alphanumeric strings using cryptographically secure random number generation.

## Features

- 🔐 **Cryptographically Secure** - Uses `Random.secure()` which sources entropy from the operating system's cryptographic random number generator
- 📦 **Multiple Formats** - Generate nonces as hex, raw bytes, base64, URL-safe base64, or alphanumeric strings
- 🎯 **Zero Dependencies** - Pure Dart implementation with no external dependencies
- ✅ **Well Tested** - Comprehensive test coverage

## Installation

Add `secure_nonce` to your `pubspec.yaml`:

```yaml
dependencies:
  secure_nonce: ^1.0.0
```

Then run:

```bash
dart pub get
```

## Usage

### Basic Usage

```dart
import 'package:secure_nonce/secure_nonce.dart';

void main() {
  final nonce = SecureNonce();

  // Generate a 16-byte hex nonce (32 characters)
  print(nonce.generate(16));
  // Output: a1b2c3d4e5f67890a1b2c3d4e5f67890
}
```

### All Generation Methods

```dart
import 'package:secure_nonce/secure_nonce.dart';

void main() {
  final nonce = SecureNonce();

  // Hex string (length * 2 characters)
  final hex = nonce.generate(16);
  print('Hex: $hex'); // 32 characters

  // Raw bytes
  final bytes = nonce.generateBytes(32);
  print('Bytes: ${bytes.length}'); // 32 bytes

  // Base64 encoded
  final base64 = nonce.generateBase64(24);
  print('Base64: $base64');

  // URL-safe Base64 (safe for URLs and filenames)
  final urlSafe = nonce.generateBase64Url(24);
  print('URL-safe Base64: $urlSafe');

  // Alphanumeric (A-Z, a-z, 0-9)
  final alphanumeric = nonce.generateAlphanumeric(16);
  print('Alphanumeric: $alphanumeric');
}
```

## API Reference

### `SecureNonce` Class

| Method | Description |
|--------|-------------|
| `generate(int length)` | Returns hex string of `length * 2` characters |
| `generateBytes(int length)` | Returns `Uint8List` of `length` bytes |
| `generateBase64(int length)` | Returns base64 string from `length` random bytes |
| `generateBase64Url(int length)` | Returns URL-safe base64 string from `length` random bytes |
| `generateAlphanumeric(int length)` | Returns alphanumeric string of exactly `length` characters |

## Security

This package uses Dart's `Random.secure()` constructor, which creates a cryptographically secure random number generator. The randomness is sourced from the platform's underlying secure random number generator (e.g., `/dev/urandom` on Linux, `CryptGenRandom` on Windows).

**Use cases:**
- Authentication tokens
- Session IDs
- CSRF tokens
- API keys
- One-time passwords
- Cryptographic nonces

## License

MIT License - see [LICENSE](LICENSE) for details.
