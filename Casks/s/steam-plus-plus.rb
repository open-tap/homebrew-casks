cask "steam-plus-plus" do
  arch arm: "arm64", intel: "x64"

  version "3.4.0"
  sha256 arm:   "751156c66d55ac5bc59ca42ba5dc956c99879e635efd10d799022aa718efa716",
         intel: "3abf3933bd13560bf958d98c88bad66db093cda3cc5328b02bea5e6420ce0add"

  url "https://github.com/BeyondDimension/SteamTools/releases/download/#{version}/Steam++_v#{version}_osx_#{arch}_aot.dmg"
  name "Watt Toolkit"
  name "Steam++"
  desc "Steam helper tools"
  homepage "https://steampp.net/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Steam++.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Caches/Steam++",
    "~/Library/Preferences/net.steampp.app.plist",
    "~/Library/Saved Application State/net.steampp.app.savedState",
    "~/Library/Steam++",
  ]
end
