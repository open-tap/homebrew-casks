cask "xpra" do
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "057d54726ecb5b3328a8784e90b7496830835f9ca1cd4ff6e6c0d404fffee6a7",
         intel: "3951aea27bedd4e71d57ccb5ebaed41910bf92399a8e986603d7b5df64a492dc"

  on_arm do
    version "7.0.3,0"
  end
  on_intel do
    version "7.0.2,0"
  end

  url "https://xpra.org/dists/MacOS/#{arch}/Xpra-#{arch}-#{version.csv.first}-r#{version.csv.second}.dmg"
  name "Xpra"
  desc "Screen and application forwarding system"
  homepage "https://github.com/Xpra-org/xpra/"

  livecheck do
    url "https://xpra.org/dists/MacOS/#{arch}/"
    regex(/href=.*?Xpra-#{arch}[._-]v?(\d+(?:\.\d+)+)(?:[._-]r(\d+))?\.dmg/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map do |match|
        if match[1]
          "#{match[0]},#{match[1]}"
        else
          match[0]
        end
      end
    end
  end

  depends_on macos: :monterey

  app "Xpra.app"
  binary "#{appdir}/Xpra.app/Contents/MacOS/Xpra", target: "xpra"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap delete: "/Library/Application Support/Xpra",
      trash:  [
        "~/Library/Application Support/Xpra",
        "~/Library/Saved Application State/org.xpra.xpra.savedState",
      ]
end
