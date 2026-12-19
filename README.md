# Homebrew Tap

Personal Homebrew formulae by Jordan.

## Custom Helix

Install the [custom Helix build](https://github.com/jkeddari/helix/releases) with automatic reload and formatting on save.

```sh
brew tap jkeddari/tap
brew trust --formula jkeddari/tap/helix-custom
brew install jkeddari/tap/helix-custom
```

The formula installs `hx` and its matching runtime for macOS and Linux on Apple Silicon/ARM64 and Intel/AMD64.

If the standard `helix` formula is already linked, unlink or uninstall it before installing this formula.
