# Security Policy

## Supported Versions

| Version | Supported |
| --- | --- |
| Latest `Formula/sealdrop.rb` on `main` | Yes |
| Older formula revisions | No |

## Reporting a Vulnerability

**Do not open a public issue or pull request for a suspected security vulnerability.**

Please report security or package-integrity issues in this Homebrew tap confidentially using either:

1. **GitHub Private Vulnerability Reporting (preferred):** [Submit a private advisory](https://github.com/sealdrop/homebrew-tap/security/advisories/new)
2. **Email:** [security@sealdrop.io](mailto:security@sealdrop.io) (see [`security.txt`](https://sealdrop.io/.well-known/security.txt))

For vulnerabilities in the CLI itself, the web app, or the Android app, please report them on the relevant repository ([`sealdrop-cli`](https://github.com/sealdrop/sealdrop-cli/security/advisories/new), [`sealdrop-web`](https://github.com/sealdrop/sealdrop-web/security/advisories/new), [`sealdrop-android`](https://github.com/sealdrop/sealdrop-android/security/advisories/new)) or via [security@sealdrop.io](mailto:security@sealdrop.io).

### What to Include

- Formula revision or commit SHA and `brew --version` / macOS or Linux platform details
- Clear reproduction steps or checksum/signature mismatch details
- Expected impact and any suggested remediation

## Response & Disclosure

- We aim to acknowledge complete reports within **3 business days** and coordinate a fix and disclosure timeline once confirmed.
- SealDrop does not currently operate a paid bug bounty program.
- Good-faith security research following this policy will not face legal action from SealDrop.

## Integrity Model

- Every formula entry in `Formula/sealdrop.rb` pins an exact `sha256` verified in CI against `checksums.txt` from the official hybrid-signed (ECDSA + ML-DSA-65) [sealdrop/sealdrop-cli](https://github.com/sealdrop/sealdrop-cli/releases) release.
- Formula updates are submitted through pull requests and validated by CI before merging to `main`.
- Full security model: [sealdrop.io/security](https://sealdrop.io/security).
