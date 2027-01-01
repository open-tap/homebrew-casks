cask "lx-music" do
  arch arm: "arm64", intel: "x64"

  version "2.12.8"
  sha256 arm:   "a4b131a9c26cb24ae05cff02fa69b2134debb7281560c3c96414b6385802915d",
         intel: "e8b3f369ce852ab911e048bd0f3fc463f02965d971610ece5434bbedda3383ca"

  url "https://github.com/lyswhut/lx-music-desktop/releases/download/v#{version}/lx-music-desktop-#{version}-#{arch}.dmg"
  name "LX Music Assistant Desktop Edition"
  name "洛雪音乐助手桌面版"
  desc "Music app base on Electron & Vue"
  homepage "https://github.com/lyswhut/lx-music-desktop/"

  depends_on macos: :monterey

  app "lx-music-desktop.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/cn.toside.music.desktop.sfl*",
    "~/Library/Application Support/lx-music-desktop",
    "~/Library/Logs/lx-music-desktop",
    "~/Library/Preferences/cn.toside.music.desktop.plist",
  ]
end
