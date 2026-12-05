cask "postbird" do
  arch arm: "arm64", intel: "x64"

  version "0.9.2"
  sha256 arm:   "d9ff6a3ea3a4002f7e3b77363aee365e75ca8b27a4128e868ef4fa571574bbc7",
         intel: "eb1e70b36aa19ce5b55452ea1a89e24d6795b570ca35d975c7ab88ef28d034d3"

  url "https://github.com/Paxa/postbird/releases/download/v#{version}/Postbird-macos-#{arch}.dmg"
  name "Postbird"
  desc "Open-source PostgreSQL GUI client"
  homepage "https://github.com/Paxa/postbird"

  depends_on macos: :sonoma

  app "Postbird.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall launchctl: "application.org.paxa.postbird.3602293.3602479.68FBE1A5-F631-4AFA-9A1E-1E06E96D41A3",
            quit:      "org.paxa.postbird"

  zap trash: [
    "~/Library/Application Support/Postbird",
    "~/Library/Preferences/com.electron.postbird.plist",
    "~/Library/Saved Application State/com.electron.postbird.savedState",
  ]
end
