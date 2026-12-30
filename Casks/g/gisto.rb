cask "gisto" do
  arch arm: "aarch64", intel: "x64"

  version "2.20.15"
  sha256 arm:   "276e295498db5582647d925ad1658c226791b46ac2919f475874e61553b11657",
         intel: "363a82d85aab34dce31b992067866206e22e739864149fa8c61c03c644646dd5"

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
