cask "mpv-app" do
  version "0.42.0"

  on_arm do
    on_sequoia do
      sha256 "be1b8d2445e6880860869c080b8710dee189721f1fa4689840db6a2c10d7be69"

      url "https://github.com/mpv-player/mpv/releases/download/v#{version}/mpv-v#{version}-macos-15-arm.zip"
    end
    on_tahoe do
      sha256 "81bffbda01d69eec566ee3f576a2d0089447ba4b21dece3954f08109d5435ce1"

      url "https://github.com/mpv-player/mpv/releases/download/v#{version}/mpv-v#{version}-macos-26-arm.zip"
    end
    on_golden_gate :or_newer do
      sha256 "87c7af5d908eb85217899b57d9a24cc9f5316daa93bb6b4a494a34cea25330b7"

      url "https://github.com/mpv-player/mpv/releases/download/v#{version}/mpv-v#{version}-macos-27-arm.zip"
    end
  end
  on_intel do
    sha256 "2d2f34350ff844b6014c35f21ca142937275e19c0c673150a8564fcd2f3bfa14"

    url "https://github.com/mpv-player/mpv/releases/download/v#{version}/mpv-v#{version}-macos-15-intel.zip"
  end

  name "mpv"
  desc "Command line media player based on MPlayer and mplayer2"
  homepage "https://mpv.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "stolendata-mpv"
  depends_on macos: :sequoia

  app "mpv.app"
  binary "#{appdir}/mpv.app/Contents/MacOS/mpv"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/.config/mpv",
    "~/Library/Caches/io.mpv",
    "~/Library/Logs/mpv.log",
    "~/Library/Preferences/io.mpv.plist",
    "~/Library/Preferences/mpv.plist",
  ]
end
