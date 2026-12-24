cask "vnote" do
  version "4.21.0"

  on_monterey :or_older do
    sha256 "6c97b56723218a3096de9af93fd1528c9d6947a5686f329371a4cc06825fa7ef"

    url "https://github.com/vnotex/vnote/releases/download/v#{version}/VNote-#{version}-mac-universal-macos12.dmg"
  end
  on_ventura :or_newer do
    sha256 "671a93a75f3165b6a46a75911867072c9d7b1e0e3ddaae3d8dfeb0cccbf3271f"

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
