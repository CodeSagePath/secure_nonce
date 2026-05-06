# secure_nonce — Project Notes

## Overview

`secure_nonce` is a tiny nonce/token generator that uses `Random.secure()` for
cryptographically secure randomness.

It intentionally stays dependency-free and provides common output encodings:

- Hex (`generate(n)`)
- Raw bytes (`generateBytes(n)`)
- Base64 (`generateBase64(n)`)
- Base64 URL-safe alphabet (`generateBase64Url(n)`)
- Alphanumeric codes (`generateAlphanumeric(n)`)

## Design choices

- **`Random.secure()`**: Uses the platform-provided CSPRNG.
- **`n` means bytes** for `generate*` methods except `generateAlphanumeric(n)`,
  where `n` means **characters**.
- **Small API surface**: Keep runtime behavior stable and predictable.

## Recommended usage

- General-purpose tokens/IDs: start at **16 bytes**.
- Higher-security tokens: **32 bytes**.
- Human-entered codes: keep short, but ensure server-side rate limiting.

This library generates randomness only; it does not do encryption/hashing.

## Development

### Requirements

- Dart SDK `>=3.8.0 <4.0.0`

### Commands

```sh
dart pub get
dart format --output=none .
dart analyze
dart test
```

### Lockfile policy

This is a published Dart package: `pubspec.lock` should not be committed.

## Releasing to pub.dev

1. Update `pubspec.yaml` version and `CHANGELOG.md`.
2. Ensure `dart analyze` and `dart test` are green.
3. Dry-run:
   - `dart pub publish --dry-run`
4. Publish:
   - `dart pub publish`

