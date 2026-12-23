# Homebrew Tap for SealDrop CLI

Official Homebrew tap for [SealDrop CLI](https://github.com/sealdrop/sealdrop-cli) ([sealdrop.io](https://sealdrop.io)).

## Install

```bash
brew install sealdrop/tap/sealdrop
sealdrop --version
```

Or tap once and install:

```bash
brew tap sealdrop/tap
brew install sealdrop
```

## Upgrade

```bash
brew upgrade sealdrop
```

## Platform Support

- **macOS (Apple Silicon / arm64):** standalone binary
- **Linux (x64 & arm64):** standalone binary
- **macOS (Intel / x86_64):** install via npm (Node.js 22+):
  ```bash
  npm install --global @sealdrop/cli
  ```

For direct downloads and hybrid ECDSA + ML-DSA-65 signed manifests, see [sealdrop/sealdrop-cli releases](https://github.com/sealdrop/sealdrop-cli/releases).

## License

MIT — see [`LICENSE`](LICENSE).
