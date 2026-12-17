cask "vnote" do
  version "4.19.0"

  on_monterey :or_older do
    sha256 "820c411b64ab78f07aaafbdbcfc92d3d7205acd8fef3f69e68559f34a721a7d0"

    url "https://github.com/vnotex/vnote/releases/download/v#{version}/VNote-#{version}-mac-universal-macos12.dmg"
  end
  on_ventura :or_newer do
    sha256 "9263a0ccdfa583dbc00de16e3a178c9228f65bd84ee7f685113e4f6234136d2d"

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
