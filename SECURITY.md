# Security Policy

## Reporting a Vulnerability

If you discover a security or integrity issue in this Homebrew tap, please email **security@sealdrop.io** (or **support@sealdrop.io**). Do not open a public issue with exploit details.

## Integrity Model

- Every formula entry in `Formula/sealdrop.rb` pins an exact `sha256` verified in CI against `checksums.txt` from the official hybrid-signed [sealdrop/sealdrop-cli](https://github.com/sealdrop/sealdrop-cli/releases) release.
- Formula updates are submitted through pull requests and validated by CI before merging to `main`.
