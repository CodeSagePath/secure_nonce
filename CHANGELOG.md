# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-12-23

### Added
- Initial release of `secure_nonce` package
- `SecureNonce` class for cryptographically secure nonce generation
- `generate(int length)` - Generate hex-encoded nonces
- `generateBytes(int length)` - Generate raw byte arrays
- `generateBase64(int length)` - Generate base64-encoded nonces
- `generateBase64Url(int length)` - Generate URL-safe base64-encoded nonces
- `generateAlphanumeric(int length)` - Generate alphanumeric string nonces
- Comprehensive documentation and examples
- Full test coverage
