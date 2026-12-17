cask "spotube" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.2.0"
  sha256 arm:   "fa4d430bbcc32f6eadfd2f4ef265fcc6960873cd82798bf380c37206ce2b53f3",
         intel: "c9d8ff6867ea2704a88dcbebce82ccdf3afcd174c2143740f6e0cfc2f68bb41b"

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
