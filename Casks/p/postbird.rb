cask "postbird" do
  arch arm: "arm64", intel: "x64"

  version "0.9.3"
  sha256 arm:   "fc44cbc9a4715bfdc34e0105dd7a0e57398a6c3490c3ac3d6f8f79a888a74b52",
         intel: "d302134434416c89bd0d17c4c8c654edc874e7dd5c783cb830c0d2f60954a5f1"

  url "https://github.com/Paxa/postbird/releases/download/v#{version}/Postbird-macos-#{arch}.dmg"
  name "Postbird"
  desc "Open-source PostgreSQL GUI client"
  homepage "https://github.com/Paxa/postbird"

  depends_on macos: :sonoma

  app "Postbird.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall launchctl: "application.org.paxa.postbird.*",
            quit:      "org.paxa.postbird"

  zap trash: [
    "~/Library/Application Support/Postbird",
    "~/Library/Preferences/*.postbird.plist",
    "~/Library/Saved Application State/com.electron.postbird.savedState",
    "~/Library/WebKit/org.paxa.postbird",
  ]
end
