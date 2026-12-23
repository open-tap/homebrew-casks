cask "omlx" do
  version "0.8.8"
  sha256 "cfe85a3fd7f022ed467a80c406fa28447befdd90d72889a1d761f0ef5e4614de"

  url "https://github.com/jundot/omlx/releases/download/v#{version}/oMLX-#{version}-macos26-27.dmg"
  name "oMLX"
  desc "MLX server with smart caching"
  homepage "https://omlx.ai/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  # macos26 version defines the minimum OS as macos15
  depends_on macos: :tahoe

  app "oMLX.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "app.omlx"

  zap trash: [
        "~/Library/Application Support/oMLX",
        "~/Library/Caches/app.omlx",
        "~/Library/HTTPStorages/app.omlx",
      ],
      rmdir: "~/.omlx"
end
