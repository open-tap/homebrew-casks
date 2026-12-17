cask "gisto" do
  arch arm: "aarch64", intel: "x64"

  version "2.20.9"
  sha256 arm:   "0829a39fa6f5afad3b5a85294eab538b99e5b0972c4ff9f0be8271d66531a3c6",
         intel: "5767aad5e6dc828a5622ccd2d0bd41218a6dfc85c51aab2a060c2e57d51d923c"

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
