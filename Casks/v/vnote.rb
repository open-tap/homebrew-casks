cask "vnote" do
  version "4.17.0"

  on_monterey :or_older do
    sha256 "cc4f501603e6add059f5b22576160354711def92d8a6ef3a8754c5f258ccef97"

    url "https://github.com/vnotex/vnote/releases/download/v#{version}/VNote-#{version}-mac-universal-macos12.dmg"
  end
  on_ventura :or_newer do
    sha256 "a4a554266cdb095cf4e039b7b9b2c53e59044f2075ae53a017c980683b6d1476"

    url "https://github.com/vnotex/vnote/releases/download/v#{version}/VNote-#{version}-mac-universal.dmg"
  end

  name "VNote"
  desc "Note-taking platform"
  homepage "https://docs.vnote.fun/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "VNote.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Application Support/VNote",
    "~/Library/Preferences/com.vnotex.vnote.plist",
    "~/Library/Preferences/fun.vnote.vnote.plist",
    "~/Library/Preferences/VNote",
    "~/Library/Caches/VNote*",
    "~/Documents/vnote_notebook",
  ]
end
