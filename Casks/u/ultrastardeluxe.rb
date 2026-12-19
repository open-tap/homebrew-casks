cask "ultrastardeluxe" do
  arch arm: "ARM", intel: "x86"

  version "2026.12.1"
  sha256 arm:   "780b9403ae59ff551e44ed1eea17c8afa3d6e943f398021f6cbbfa055f80e5c3",
         intel: "f3b6e441be5ae030cd3fa1181d4a599283cc991bfc04bb796c8b15387a3b6c98"

  url "https://github.com/UltraStar-Deluxe/USDX/releases/download/v#{version}/UltraStarDeluxe-mac-#{arch}-#{version}.dmg"
  name "UltraStar Deluxe"
  desc "Karaoke game"
  homepage "https://usdx.eu/"

  depends_on :macos

  app "UltraStar Deluxe.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "org.ultrastardeluxe.ultrastardeluxe"

  zap trash: [
    "~/Library/Application Support/UltraStar Deluxe",
    "~/Library/Application Support/UltraStarDeluxe1.3",
    "~/Library/Logs/UltraStar Deluxe",
  ]
end
