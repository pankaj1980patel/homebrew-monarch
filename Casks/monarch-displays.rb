cask "monarch-displays" do
  version "0.1.2"
  sha256 "a97e9dc454ea917b882d5a0a9d450c1239afa17ffa3cad7b5e558acd100b316b"

  url "https://github.com/pankaj1980patel/monarch/releases/download/v#{version}/MonarchDisplays-#{version}.zip"
  name "Monarch Displays"
  desc "Brightness slider for every display, with Auto Brightness"
  homepage "https://github.com/pankaj1980patel/monarch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Monarch Displays.app"

  # Not notarized yet: clear the "downloaded from the internet" mark so macOS opens it without
  # the "could not verify" dialog. Only for installs from this tap, which the user has trusted.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "Monarch Displays.app"],
        chdir:          "{{appdir}}",
        writable_paths: ["{{appdir}}/Monarch Displays.app"],
        must_succeed:   false
  end

  uninstall quit: "dev.monarch.Displays"

  zap trash: [
    "~/Library/Logs/Monarch Displays",
    "~/Library/Preferences/dev.monarch.Displays.plist",
  ]

  caveats <<~EOS
    If Monarch is installed and running, Monarch Displays stays out of the way and Monarch's brightness controls are used.
  EOS
end
