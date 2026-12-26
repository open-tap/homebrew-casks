cask "gisto" do
  arch arm: "aarch64", intel: "x64"

  version "2.20.14"
  sha256 arm:   "0e77719816aa19b1b8d5da13ebf630577c3749d74fc2a5495f56d89c02ac5a0d",
         intel: "d6363581b9dd6df98ac930e77962cb6b16697bb06b62feac00c093d53e00bd05"

  url "https://github.com/Gisto/Gisto/releases/download/v#{version}/Gisto_#{version}_#{arch}.dmg"
  name "Gisto"
  desc "Snippets management desktop application"
  homepage "https://www.gisto.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Gisto.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Application Support/com.gisto#{version.major}.app",
    "~/Library/Application Support/Gisto",
    "~/Library/Caches/com.gisto#{version.major}.app",
    "~/Library/Caches/com.gistoapp.gisto#{version.major}",
    "~/Library/Logs/Gisto",
    "~/Library/Preferences/com.gistoapp.gisto*.plist",
    "~/Library/Saved Application State/com.gistoapp.gisto#{version.major}.savedState",
    "~/Library/WebKit/com.gisto#{version.major}.app",
  ]
end
