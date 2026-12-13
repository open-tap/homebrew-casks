cask "gisto" do
  arch arm: "aarch64", intel: "x64"

  version "2.20.6"
  sha256 arm:   "9003b8a7ae40fcfe81233b491bcdebe0843436abc29ea155d08a501545233ad3",
         intel: "e9f35be8863d77772a1f46a9209ff41cbe78a87ff445bb6f4ecc3a658fd6919d"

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
