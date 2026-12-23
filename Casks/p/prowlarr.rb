cask "prowlarr" do
  arch arm: "arm64", intel: "x64"

  version "3.2.1.5871"
  sha256 arm:   "941f2d02aa4bff3199e94bcd3c220ca62edacaf8122ce3d525063afd1cdab71e",
         intel: "d631a586a1b0387e88f08efa4ad9da832fa1a5831d427560f68800797d205c10"

  url "https://github.com/Prowlarr/Prowlarr/releases/download/v#{version}/Prowlarr.master.#{version}.osx-app-core-#{arch}.zip"
  name "Prowlarr"
  desc "Indexer manager/proxy for various PVR apps"
  homepage "https://prowlarr.com/"

  livecheck do
    url "https://prowlarr.servarr.com/v1/update/master/changes?os=osx&arch=#{arch}"
    strategy :json do |json|
      json.map { |item| item["version"] }
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Prowlarr.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "com.osx.prowlarr.com"

  zap trash: [
    "~/.config/Prowlarr",
    "~/Library/Application Support/Prowlarr",
  ]
end
