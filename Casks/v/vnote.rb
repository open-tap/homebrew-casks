cask "vnote" do
  version "4.17.0"

  on_monterey :or_older do
    sha256 "3b78ee6036497ba3f707f0ae09dd29d92e1987d2a48c2d103f5d0b0ba895f280"

    url "https://github.com/vnotex/vnote/releases/download/v#{version}/VNote-#{version}-mac-universal-macos12.dmg"
  end
  on_ventura :or_newer do
    sha256 "b8f9e33085da5fd4ee8c931b0ab12117eee2de12f11a2e2b52f9a617b1b89f85"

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
    "~/Library/Preferences/VNote",
  zap trash: [
    "~/Library/Application Support/VNote",
    "~/Library/Preferences/com.vnotex.vnote.plist",
    "~/Library/Preferences/fun.vnote.vnote.plist",
    "~/Library/Preferences/VNote",
    "~/Library/Caches/VNote*",
    "~/Documents/vnote_notebook",
  ]
end
