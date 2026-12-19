cask "galaxybudsclient" do
  arch arm: "arm64", intel: "x64"

  version "6.0.0"
  sha256 arm:   "fdba3ca998d92bbcbf0db023ca3ad0b25448da7d47d611b41dd1876150647827",
         intel: "002ccd675e42637c57232d6afe46d9fbbf0d8c6ec41c81d0136aab4d02b0fb43"

  url "https://github.com/ThePBone/GalaxyBudsClient/releases/download/#{version}/GalaxyBudsClient_macOS_#{arch}.pkg"
  name "GalaxyBudsClient"
  desc "Unofficial manager for the Buds, Buds+, Buds Live and Buds Pro"
  homepage "https://github.com/ThePBone/GalaxyBudsClient"

  depends_on macos: :monterey

  pkg "GalaxyBudsClient_macOS_#{arch}.pkg"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall pkgutil: "me.timschneeberger.galaxybudsclient"

  zap trash: [
    "~/Library/Application Support/GalaxyBudsClient",
    "~/Library/Preferences/me.timschneeberger.galaxybudsclient.plist",
    "~/Library/Saved Application State/me.timschneeberger.galaxybudsclient.savedState",
  ]
end
