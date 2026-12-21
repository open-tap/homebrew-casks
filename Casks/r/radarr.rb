cask "radarr" do
  arch arm: "arm64", intel: "x64"

  version "7.1.2.11103"
  sha256 arm:   "8f7f75ec88ab17b697dafeb1ec5d627c1ce10bb69b26c7c060721413af9d82bd",
         intel: "bda9e26574548e87f1ec7611e8360670b71b151e568d60afe3fa8b766036ebf2"

  url "https://github.com/Radarr/Radarr/releases/download/v#{version}/Radarr.master.#{version}.osx-app-core-#{arch}.zip"
  name "Radarr"
  desc "Fork of Sonarr to work with movies à la Couchpotato"
  homepage "https://radarr.video/"

  livecheck do
    url "https://radarr.servarr.com/v1/update/master/changes?os=osx&arch=#{arch}"
    strategy :json do |json|
      json.map { |item| item["version"] }
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Radarr.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "com.osx.radarr.video"

  zap trash: "~/.config/Radarr"
end
