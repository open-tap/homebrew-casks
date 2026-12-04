cask "chromium-gost" do
  arch arm: "arm64", intel: "amd64"

  on_monterey :or_older do
    version "150.0.7871.224"
    sha256 arm:   "9bc80d7ecd9caf43459d89d4c4880f95aae333b4a73ab6e886b59018cae1e2e7",
           intel: "e4dbe5b029c0c688c5c077e5818a9e2ad00caad76feb697f6c8f9d3b016f709a"
    livecheck do
      skip "Legacy version"
    end
  end
  on_ventura :or_newer do
    version "156.0.8078.129"
    sha256 arm:   "3daad45c2402d4cedac13733665dff0f1ca827c3b6a795cadcc421f8d1a9c619",
           intel: "e9116f1a2bde2678846c53d55eee1667de186e52aeb3258a84dadc59e0f2ca5b"
    livecheck do
      url :url
      strategy :github_latest
    end
  end

  url "https://github.com/deemru/Chromium-Gost/releases/download/#{version}/chromium-gost-#{version}-macos-#{arch}.tar.bz2"
  name "Chromium-Gost"
  desc "Browser based on Chromium with support for GOST cryptographic algorithms"
  homepage "https://github.com/deemru/Chromium-Gost"

  depends_on macos: :monterey

  app "Chromium-Gost.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Application Support/Chromium",
    "~/Library/Caches/Chromium",
    "~/Library/Preferences/ru.cryptopro.chromium-gost.plist",
  ]
end
