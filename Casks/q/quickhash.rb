cask "quickhash" do
  version "3.3.4"
  sha256 "d5b73524b0d62a7f100f7a6f976eaad98968f03f20f6d6b6c28040f9c255a884"

  url "https://github.com/tedsmith/quickhash/releases/download/v#{version}/QuickHash-Gui-AppleOSX-v#{version}.zip"
  name "Quickhash"
  desc "Data hashing tool"
  homepage "https://www.quickhash-gui.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos
  # Update the date manually when updating the version.
  container nested: "Quickhash-GUI_01112023.dmg"

  app "Quickhash-GUI.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "www.Quickhash-GUI.org"

  zap trash: [
    "~/.Quickhash-GUI",
    "~/Library/Saved Application State/www.Quickhash-GUI.org.savedState",
  ]

  caveats do
    requires_rosetta
  end
end
