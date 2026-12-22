# Homebrew tap for Monarch

Casks for [Monarch](https://github.com/pankaj1980patel/monarch), a lightweight window manager for macOS, and its two companion apps.

```sh
brew trust pankaj1980patel/monarch                         # Homebrew 7 and later, once
brew install --cask pankaj1980patel/monarch/monarch
```

| Cask | App |
|---|---|
| `monarch` | Monarch: window manager, with screenshots and display brightness built in |
| `monarch-shot` | Monarch Shot: just the screenshots (annotate, pin, copy text, scrolling capture) |
| `monarch-displays` | Monarch Displays: just the display brightness sliders and Auto Brightness |

Use the full name: Homebrew's own `monarch` cask is a different app.

Homebrew 7 loads casks only from taps you trust, so `brew trust` comes first (once). Older Homebrew has no `brew trust`: skip that line.

The apps aren't notarized yet. If macOS refuses to open one, run `xattr -dr com.apple.quarantine "/Applications/Monarch.app"` (or the app's own name).

The apps, their source and their releases are in [pankaj1980patel/monarch](https://github.com/pankaj1980patel/monarch).
