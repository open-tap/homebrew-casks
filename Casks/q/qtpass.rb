cask "qtpass" do
  version "1.8.6"
  sha256 "f7aa11c449c1e0f93c5aecde2c98b6e660466bca4de0f5c9321875df5d557d50"

  url "https://github.com/IJHack/qtpass/releases/download/v#{version}/qtpass-#{version}.dmg"
  name "QtPass"
  desc "Multi-platform GUI for pass, the standard unix password manager"
  homepage "https://qtpass.org/"

  depends_on macos: :ventura

  app "QtPass.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "org.qtpass"

  zap trash: [
    "~/Library/Preferences/com.ijhack.QtPass.plist",
    "~/Library/Preferences/org.ijhack.QtPass.plist",
    "~/Library/Saved Application State/org.qtpass.savedState",
  ]
end
