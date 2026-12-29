cask "deadbeef@nightly" do
  version "1.10.4"
  sha256 "ebc89823695322850b26575bb469b235f8d98aab12e54952c096b5f792f03531"

  url "https://downloads.sourceforge.net/deadbeef/Builds/#{version}/macOS/deadbeef-#{version}-macos-universal.zip"
  name "DeaDBeeF"
  desc "Modular audio player"
  homepage "https://deadbeef.sourceforge.io/"

  depends_on :macos

  livecheck do
    url "https://sourceforge.net/projects/deadbeef/rss?path=/Builds"
    regex(%r{url=.*?/v?(\d+(?:\.\d+)+)/macOS/deadbeef[._-]?v?\d+(?:\.\d+)+-macos-universal\.zip}i)
  end

  app "DeaDBeeF.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Preferences/com.deadbeef.deadbeef.plist",
    "~/Library/Preferences/deadbeef",
    "~/Library/Saved Application State/com.deadbeef.deadbeef.savedState",
  ]
end
