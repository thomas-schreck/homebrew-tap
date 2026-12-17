# Homebrew tap

Apps by Thomas Schreck, for Apple silicon:

- [hexwerk](https://github.com/thomas-schreck/hexwerk), a native macOS hex
  editor with Kaitai Struct, YARA-X and scripting.
- [lesewerk](https://github.com/thomas-schreck/lesewerk), a native macOS
  Markdown viewer with dark mode and Vim keys.
- [fernwerk](https://github.com/thomas-schreck/fernwerk), remote folders
  over SFTP in the macOS Finder (macOS 27).

```sh
brew tap thomas-schreck/tap
brew trust thomas-schreck/tap                     # Homebrew asks before using third-party taps
brew install --cask thomas-schreck/tap/hexwerk    # the hexwerk app
brew install thomas-schreck/tap/hexwerk           # the hexwerk command line tool
brew install --cask thomas-schreck/tap/lesewerk   # the lesewerk app
brew install --cask thomas-schreck/tap/fernwerk   # the Fernwerk app
```

All apps are signed with a Developer ID, notarized by Apple, and update
themselves (Sparkle).

The casks and the formula are updated automatically by each app's release
workflow (`update.sh`). Issues and questions belong in the app's repository.
