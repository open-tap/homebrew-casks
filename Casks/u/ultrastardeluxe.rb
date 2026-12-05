cask "ultrastardeluxe" do
  arch arm: "ARM", intel: "x86"

  version "2026.12.0"
  sha256 arm:   "b0e8b6009eb8f18553798d7a322c7b5170a2bfe1d1e4929d1d6f36e4af8bd975",
         intel: "1623b8b89661d476918a29d9e08c80452d6d334560fc62e64a043eaabe3985e5"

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
