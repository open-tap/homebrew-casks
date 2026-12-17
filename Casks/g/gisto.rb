cask "gisto" do
  arch arm: "aarch64", intel: "x64"

  version "2.20.10"
  sha256 arm:   "6c20133d38d4a9a2622c39dd1e1fb107c93e60f18f6d0778d2e6d4b50f90276a",
         intel: "07310c34da7e51ccf80edbf77391e2550d632fa71d5a172f652edf984129d683"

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
