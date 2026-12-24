cask "monarch-shot" do
  version "0.1.6"
  sha256 "b466345767549868997283846343353619fc467851b8253d43a328506006e6e9"

  url "https://github.com/pankaj1980patel/monarch/releases/download/v#{version}/MonarchShot-#{version}.zip"
  name "Monarch Shot"
  desc "Screenshots with annotation, pinning, text selection and scrolling capture"
  homepage "https://github.com/pankaj1980patel/monarch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Monarch Shot.app"

  # Not notarized yet: clear the "downloaded from the internet" mark so macOS opens it without
  # the "could not verify" dialog. Only for installs from this tap, which the user has trusted.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "Monarch Shot.app"],
        chdir:          "{{appdir}}",
        writable_paths: ["{{appdir}}/Monarch Shot.app"],
        must_succeed:   false
  end

  uninstall quit: "dev.monarch.Shot"

  # The OCR helper's files are shared with Monarch; it makes them again when needed.
  zap trash: [
    "~/Library/Application Support/Monarch OCR",
    "~/Library/Caches/dev.monarch.OCR",
    "~/Library/Caches/dev.monarch.Shot",
    "~/Library/Logs/Monarch OCR",
    "~/Library/Logs/Monarch Shot",
    "~/Library/Preferences/dev.monarch.Shot.plist",
  ]

  caveats <<~EOS
    Allow it in System Settings → Privacy & Security → Screen & System Audio Recording.
    If Monarch is installed and running, Monarch Shot stays out of the way and Monarch takes the screenshots.
  EOS
end
