# Homebrew tap for Monarch

Casks for [Monarch](https://github.com/pankaj1980patel/monarch), a lightweight window manager for macOS, and its two companion apps. They need macOS 15 or later.

## Install

Trust the tap once (Homebrew 7 and later load casks only from taps you trust; older Homebrew has no `brew trust`, so skip that line):

```sh
brew trust pankaj1980patel/monarch
```

Then install any of the three:

```sh
brew install --cask pankaj1980patel/monarch/monarch            # Monarch: window manager, with screenshots and brightness
brew install --cask pankaj1980patel/monarch/monarch-shot       # Monarch Shot: just the screenshots
brew install --cask pankaj1980patel/monarch/monarch-displays   # Monarch Displays: just the brightness
```

Use the full name: Homebrew's own `monarch` cask is a different app.

| Cask | App | Permission to allow |
|---|---|---|
| `monarch` | Monarch: window manager, with screenshots and display brightness built in | Accessibility |
| `monarch-shot` | Monarch Shot: screenshots (annotate, pin, copy text, scrolling capture); keys changed in **Keyboard Shortcuts…** in its menu | Screen & System Audio Recording |
| `monarch-displays` | Monarch Displays: brightness sliders for every display, and Auto Brightness | None |

Monarch already includes screenshots and brightness. Monarch Shot and Monarch Displays are for when you don't want the window manager; if you install them next to Monarch, they stay out of the way while Monarch runs.

Allow each permission in System Settings → Privacy & Security.

## First launch

Apps installed from this tap open without macOS's "could not verify" warning. They aren't notarized by Apple yet, so each cask clears the "downloaded from the internet" mark after installing, which is what that warning checks.

A zip downloaded by hand from the [releases page](https://github.com/pankaj1980patel/monarch/releases/latest) still gets the warning the first time. Open the app once, then click **Open Anyway** in System Settings → Privacy & Security, or run:

```sh
xattr -dr com.apple.quarantine "/Applications/Monarch.app"           # or "Monarch Shot.app", "Monarch Displays.app"
```

## Update

```sh
brew upgrade --cask pankaj1980patel/monarch/monarch pankaj1980patel/monarch/monarch-shot pankaj1980patel/monarch/monarch-displays
```

(`brew upgrade --cask` with no names updates every cask you have.)

## Uninstall

```sh
brew uninstall --cask pankaj1980patel/monarch/monarch
brew uninstall --cask pankaj1980patel/monarch/monarch-shot
brew uninstall --cask pankaj1980patel/monarch/monarch-displays
```

Add `--zap` to also delete the app's settings, caches and logs (for Monarch that includes your `config.jsonc`):

```sh
brew uninstall --cask --zap pankaj1980patel/monarch/monarch
brew uninstall --cask --zap pankaj1980patel/monarch/monarch-shot
brew uninstall --cask --zap pankaj1980patel/monarch/monarch-displays
```

Then, if you want the tap gone too:

```sh
brew untrust pankaj1980patel/monarch
brew untap pankaj1980patel/monarch
```

Without Homebrew: turn off **Launch at Login** in the app's menu bar menu, quit it, and move it from Applications to the Bin. To delete its files as well:

```sh
# Monarch
rm -rf ~/Library/Application\ Support/Monarch ~/Library/Caches/dev.monarch.Monarch ~/Library/Logs/Monarch
defaults delete dev.monarch.Monarch
sudo rm -f /usr/local/bin/monarch /opt/homebrew/bin/monarch     # only if you linked the monarch command yourself
# Monarch Shot
rm -rf ~/Library/Caches/dev.monarch.Shot ~/Library/Logs/Monarch\ Shot
defaults delete dev.monarch.Shot
# Monarch Displays
rm -rf ~/Library/Logs/Monarch\ Displays
defaults delete dev.monarch.Displays
# The text reader Monarch and Monarch Shot share (once neither is installed)
rm -rf ~/Library/Application\ Support/Monarch\ OCR ~/Library/Caches/dev.monarch.OCR ~/Library/Logs/Monarch\ OCR
```

The apps, their source and their releases are in [pankaj1980patel/monarch](https://github.com/pankaj1980patel/monarch).
