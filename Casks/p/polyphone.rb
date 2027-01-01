cask "polyphone" do
  on_big_sur :or_older do
    macos_version = "_MacOS_10.13"

    version "2.5.1,130"
    sha256 "03b3509f8a6af45a7de6b93aeaf62bf5fae552aba7806b0ac46cf24ba57f37e3"

    url "https://www.polyphone.io/download/0/v#{version.csv.second}/Polyphone#{macos_version}-#{version.csv.first}.dmg",
        user_agent: :browser

    livecheck do
      skip "Legacy version"
    end

    caveats do
      requires_rosetta
    end
  end
  on_monterey :or_newer do
    macos_version = "macOS_12"

    arch intel: "_Intel"

    version "2.7.4"
    sha256 arm:   "bc5c3e9bc409f97ab95f5ebea3dc266e89137d94f59ef804bc8f6fdbe35bcd2b",
           intel: "1ea16a463a17392150a3711188a1ef256eab54e7e9a1e88ac21ade4e6d778622"

    url "https://github.com/davy7125/polyphone/releases/download/#{version}/Polyphone_#{version}-#{macos_version}#{arch}.dmg"

    livecheck do
      url :url
      regex(/^Polyphone[._-]v?(\d+(?:\.\d+)+)[._-]#{macos_version}#{arch}\.dmg$/i)
      strategy :github_releases do |releases, regex|
        releases.reject { |release| release["draft"] || release["prerelease"] }.flat_map do |release|
          release["assets"].filter_map { |asset| asset["name"][regex, 1] }
        end
      end
    end
  end

  name "Polyphone"
  desc "Soundfont editor for quickly designing musical instruments"
  homepage "https://www.polyphone.io/en"

  depends_on :macos

  app "Polyphone.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "fr.polyphone.Polyphone"

  zap trash: [
    "~/Library/Preferences/com.polyphone.Polyphone.plist",
    "~/Library/Saved Application State/fr.polyphone.Polyphone.savedState",
  ]
end
