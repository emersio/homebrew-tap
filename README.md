# Emersio Homebrew tap

Mac apps by terminalis, for Apple Silicon Macs on macOS 14 or later.

```sh
brew install --cask emersio/tap/apix
brew install --cask emersio/tap/envarso
brew install --cask emersio/tap/wenpad
```

`brew upgrade` installs new versions.

The apps are signed ad hoc and not notarized by Apple. Homebrew checks each download against the SHA-256 in its
cask, and the cask then clears the app's quarantine flag, so macOS opens it without its warning for unnotarized apps.

`brew uninstall --cask <app>` keeps your data. Adding `--zap` also moves it to the Trash, Envarso's library, WenPad's
unsaved drafts and Apix's AI models included.

## How it works

Each app has a cask in `Casks/`. Its release workflow attaches the signed app to the GitHub Release, then starts
`.github/workflows/bump.yml` here with the new version and its SHA-256, which updates the cask.

**Adding an app:** add `Casks/<app>.rb`, a copy of an existing cask with the app's own name, repository, description,
homepage and identifier.
