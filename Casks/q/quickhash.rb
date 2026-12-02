cask "quickhash" do
  version "3.3.4,01112023"
  sha256 "d5b73524b0d62a7f100f7a6f976eaad98968f03f20f6d6b6c28040f9c255a884"

  url "https://github.com/tedsmith/quickhash/releases/download/v#{version.csv.first}/QuickHash-Gui-AppleOSX-v#{version.csv.first}.zip"
  name "Quickhash"
  desc "Data hashing tool"
  homepage "https://www.quickhash-gui.org/"

  livecheck do
    url :url
    strategy :github_latest do |json|
      asset = json["assets"]&.find do |a|
        a["name"].match?(/QuickHash-Gui-AppleOSX-v.*\.zip/i)
      end
      next if asset.nil?

      release_version = json["tag_name"].delete_prefix("v")

      Dir.mktmpdir do |tmpdir|
        zip_path = File.join(tmpdir, asset["name"])
        system("/usr/bin/curl", "-fsSL", asset["browser_download_url"], "-o", zip_path)

        entries = `/usr/bin/unzip -Z1 #{zip_path}`.lines.map(&:strip)

        dmg_name = entries.find { |e| e.end_with?(".dmg") }
        source_version = dmg_name[/_(\d+)\.dmg/, 1]

        if source_version
          "#{release_version},#{source_version}"
        else
          release_version
        end
      end
    end
  end

  depends_on :macos
  # Update the date manually when updating the version.
  container nested: "Quickhash-GUI_01112023.dmg"

  app "Quickhash-GUI.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "www.Quickhash-GUI.org"

  zap trash: [
    "~/.Quickhash-GUI",
    "~/Library/Saved Application State/www.Quickhash-GUI.org.savedState",
  ]

  caveats do
    requires_rosetta
  end
end
