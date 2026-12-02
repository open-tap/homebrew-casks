cask "tortoisehg" do
  version "7.2.5"
  sha256 "c1efe017c134a99665bfb755c357fd8e0f72d3ed409a7281c5158ff11e883764"

  url "https://www.mercurial-scm.org/release/tortoisehg/macos/TortoiseHg-#{version}-mac-x64-qt5.dmg"
  name "TortoiseHg"
  desc "Tools for the Mercurial distributed revision control system"
  homepage "https://tortoisehg.bitbucket.io/"

  livecheck do
    url "https://www.mercurial-scm.org/release/tortoisehg/macos/"
    regex(/TortoiseHg-(\d+(?:\.\d+)*)-mac-x64-qt5\.dmg/i)
  end

  depends_on :macos

  app "TortoiseHg.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "org.pythonmac.tortoisehg.thg"

  zap trash: "~/.config/tortoisehg.org"

  caveats do
    requires_rosetta
  end
end
