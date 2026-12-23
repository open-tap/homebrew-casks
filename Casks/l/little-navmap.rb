cask "little-navmap" do
  version "3.2.5"
  sha256 "313b0b08b9632cb24846a4351418f598fed80f21db5a4a577bb297eb1df8b401"

  url "https://github.com/albar965/littlenavmap/releases/download/v#{version}/LittleNavmap-macOS-#{version}.zip"
  name "Little Navmap"
  desc "Flight planning and navigation and airport search and information system"
  homepage "https://albar965.github.io/littlenavmap.html"

  depends_on :macos

  app "Little Navconnect.app"
  app "Little Navmap.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: [
    "com.yourcompany.littlenavconnect",
    "com.yourcompany.littlenavmap",
  ]

  zap trash: [
    "~/.config/ABarthel",
    "~/Library/Saved Application State/com.yourcompany.littlenavmap.savedState",
  ]

  caveats do
    requires_rosetta
    <<~EOS
      "The X-Plane plugin will be at #{staged_path} after installation."
    EOS
  end
end
