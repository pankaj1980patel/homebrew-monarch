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
| `monarch-shot` | Monarch Shot: screenshots (annotate, pin, copy text, scrolling capture) | Screen & System Audio Recording |
| `monarch-displays` | Monarch Displays: brightness sliders for every display, and Auto Brightness | None |

Monarch already includes screenshots and brightness. Monarch Shot and Monarch Displays are for when you don't want the window manager; if you install them next to Monarch, they stay out of the way while Monarch runs.

Allow each permission in System Settings → Privacy & Security.

## First launch

The apps aren't notarized yet. If macOS refuses to open one, run:

```sh
xattr -dr com.apple.quarantine "/Applications/Monarch.app"           # or "Monarch Shot.app", "Monarch Displays.app"
```

## Update and uninstall

```sh
brew upgrade --cask pankaj1980patel/monarch/monarch
brew uninstall --cask pankaj1980patel/monarch/monarch
brew uninstall --cask --zap pankaj1980patel/monarch/monarch          # also removes settings, caches and logs
```

The same works for `monarch-shot` and `monarch-displays`.

The apps, their source and their releases are in [pankaj1980patel/monarch](https://github.com/pankaj1980patel/monarch).
