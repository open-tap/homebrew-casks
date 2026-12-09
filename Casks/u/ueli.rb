cask "ueli" do
  arch arm: "-arm64"

  version "9.29.2"
  sha256 arm:   "907ab7ecc6cf6e38766c3ac9d7012a499eae07869273a1953942ff7071a1c98e",
         intel: "54a71c5fd9809619ca9496a302ce77399bdafe10897ddc93d1fadcb76814e5ad"

  url "https://github.com/oliverschwendener/ueli/releases/download/v#{version}/Ueli-#{version}#{arch}.dmg"
  name "Ueli"
  desc "Keystroke launcher"
  homepage "https://ueli.app/"

  deprecate! date: "2026-12-10", because: :discontinued

  depends_on macos: :monterey

  app "Ueli.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "ueli"

  zap trash: [
    "~/Library/Application Support/ueli",
    "~/Library/Logs/ueli",
    "~/Library/Preferences/com.electron.ueli.plist",
  ]
end
