cask "vnote" do
  version "4.20.0"

  on_monterey :or_older do
    sha256 "6c97b56723218a3096de9af93fd1528c9d6947a5686f329371a4cc06825fa7ef"

    url "https://github.com/vnotex/vnote/releases/download/v#{version}/VNote-#{version}-mac-universal-macos12.dmg"
  end
  on_ventura :or_newer do
    sha256 "ead3af0081215fecb3fe04f2a63adf1e3f05231e2d3dc453c101978025247153"

    url "https://github.com/vnotex/vnote/releases/download/v#{version}/VNote-#{version}-mac-universal.dmg"
  end

  name "VNote"
  desc "Note-taking platform"
  homepage "https://docs.vnote.fun/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "VNote.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
        "~/Library/Application Support/VNote",
        "~/Library/Caches/VNote*",
        "~/Library/Preferences/*.vnote.plist",
        "~/Library/Preferences/VNote",
      ],
      rmdir: "~/Documents/vnote_notebook"
end
