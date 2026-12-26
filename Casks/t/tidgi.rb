cask "tidgi" do
  arch arm: "arm64", intel: "x64"

  version "0.16.0"
  sha256 arm:   "a5ca559226ed425d0cc91da056aaf61aa406229df087cdd90d14a97dbbea4bfd",
         intel: "4fdbf62de99f23ace22b64e2984b91f99e18d340def16bb09582fc392b0af94d"

  base_version = version.split("-").first
  url "https://github.com/tiddly-gittly/TidGi-Desktop/releases/download/v#{version}/TidGi-darwin-#{arch}-#{base_version}.zip"
  name "TidGi"
  desc "Personal knowledge-base app"
  homepage "https://github.com/tiddly-gittly/TidGi-Desktop"

  livecheck do
    url :url
    regex(/^\D*?(\d+(?:\.\d+)+.*)$/i)
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "TidGi.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "com.tidgi"

  zap trash: [
    "~/Library/Application Support/TidGi",
    "~/Library/Caches/com.tidgi.app",
    "~/Library/Caches/com.tidgi.app.ShipIt",
    "~/Library/Preferences/com.tidgi.app.plist",
    "~/Library/Preferences/com.tidgi.plist",
    "~/Library/Saved Application State/com.microsoft.VSCode.savedState",
  ]
end
