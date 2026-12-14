cask "vnote" do
  version "4.18.0"

  on_monterey :or_older do
    sha256 "cb8b69c8d47cbc6ddb34d1222313e5326a0982d298431c042ae820097240d8e4"

    url "https://github.com/vnotex/vnote/releases/download/v#{version}/VNote-#{version}-mac-universal-macos12.dmg"
  end
  on_ventura :or_newer do
    sha256 "e601148451554be260041c1d7954d90abe561472b561daf67daa784678421b1d"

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
