cask "deadbeef@nightly" do
  version "1.11.1-alpha"
  sha256 "cbc497054e226315c3e99d493cb10db6e5f455f6943d0da6e6f9579ff4de668c"

  url "https://downloads.sourceforge.net/deadbeef/Builds/#{version}/macOS/deadbeef-#{version}-macos-universal.zip"
  name "DeaDBeeF"
  desc "Modular audio player"
  homepage "https://deadbeef.sourceforge.io/"

  livecheck do
    url "https://sourceforge.net/projects/deadbeef/rss?path=/Builds/master/macOS"
    regex(/deadbeef[._-]v?(\d+(?:\.\d+)+(?:-alpha)?)[._-]macos[._-]universal\.zip/i)
    strategy :page_match
  end

  depends_on macos: :monterey

  app "DeaDBeeF.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Application Support/Deadbeef",
    "~/Library/Preferences/com.deadbeef.deadbeef.plist",
    "~/Library/Preferences/deadbeef",
    "~/Library/Saved Application State/com.deadbeef.deadbeef.savedState",
  ]
end
