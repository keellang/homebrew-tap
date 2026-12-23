# Homebrew Tap for Keel

Official [Homebrew](https://brew.sh) tap for the **[Keel](https://github.com/keellang/keel)** programming language.

## Install

```sh
brew tap keellang/tap
brew install keel
```

Or in one command:

```sh
brew install keellang/tap/keel
```

## Supported Platforms

- macOS Apple Silicon (`aarch64-apple-darwin`) — requires Xcode Command Line Tools (`clang`) for native builds
- Linux `x86_64` (`x86_64-unknown-linux-gnu`) — pulls Homebrew `llvm` for native builds

## Verify

```sh
keel --version
```

## License

MIT + NO CLAUDE License (MITNC-1.0, `LicenseRef-MITNC-1.0`) — see [LICENSE](LICENSE).
