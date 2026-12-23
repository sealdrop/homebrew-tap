# Contributing

Thank you for contributing to `sealdrop/homebrew-tap`!

## Updating the Formula

Prefer running the **Update formula** GitHub Actions workflow, which fetches official release checksums from `sealdrop/sealdrop-cli` and opens a pull request automatically.

For manual pull requests:
1. Verify Ruby syntax locally: `ruby -c Formula/sealdrop.rb`
2. Ensure all `sha256` values match `checksums.txt` on the matching `sealdrop/sealdrop-cli` release tag.
3. Wait for the required `verify` CI check (syntax + checksums + Linux x64 smoke test) to pass before merging.
