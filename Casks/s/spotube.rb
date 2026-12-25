cask "spotube" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.3.0"
  sha256 arm:   "e74716cd9936ef6ca4e5775ed9a0ab80fd32f27634bf608897d7805d250eac14",
         intel: "ade9a09ab3ae59f9b654c511e3188846c15c308dcf4d68b534c42f9bdb5f1bfd"

  url "https://github.com/team-spotube/spotube/releases/download/v#{version}/Spotube-macos-#{arch}.dmg"
  name "Spotube"
  desc "Cross-platform extensible open-source music streaming platform"
  homepage "https://spotube.cc/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Spotube.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Application Scripts/oss.krtirtho.spotube",
    "~/Library/Application Support/oss.krtirtho.spotube",
  ]
end
