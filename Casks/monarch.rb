cask "monarch" do
  version "0.1.2"
  sha256 "061c1503948530ef63cc2ac7329e9604467d1cc3d734a77dc269bd45eaa3909f"

  url "https://github.com/pankaj1980patel/monarch/releases/download/v#{version}/Monarch-#{version}.zip"
  name "Monarch"
  desc "Lightweight window manager with screenshots and display brightness"
  homepage "https://github.com/pankaj1980patel/monarch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Monarch.app"
  # `monarch <action>` in a terminal, Raycast, Alfred or Shortcuts (the app's own binary, run with a command).
  binary "#{appdir}/Monarch.app/Contents/MacOS/Monarch", target: "monarch"

  # Not notarized yet: clear the "downloaded from the internet" mark so macOS opens it without
  # the "could not verify" dialog. Only for installs from this tap, which the user has trusted.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "Monarch.app"],
        chdir:          "{{appdir}}",
        writable_paths: ["{{appdir}}/Monarch.app"],
        must_succeed:   false
  end

  uninstall launchctl: "dev.monarch.Monarch.agent",
            quit:      "dev.monarch.Monarch"

  # The OCR helper's files are shared with Monarch Shot; it makes them again when needed.
  zap trash: [
    "~/Library/Application Support/Monarch OCR",
    "~/Library/Application Support/Monarch",
    "~/Library/Caches/dev.monarch.Monarch",
    "~/Library/Caches/dev.monarch.OCR",
    "~/Library/Logs/Monarch OCR",
    "~/Library/Logs/Monarch",
    "~/Library/Preferences/dev.monarch.Monarch.plist",
  ]

  caveats <<~EOS
    Allow Monarch in System Settings → Privacy & Security → Accessibility.
  EOS
end
