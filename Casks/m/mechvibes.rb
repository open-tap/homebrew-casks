cask "mechvibes" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "-macos"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "3.5.13"
  sha256 arm:          "e106a3c9579d83ea94358b3d5844cd495cd00bc877d4b2b4697b35855773e186",
         intel:        "45d0c366913ac05fbd025bd5607c0cef8c73f484d47b36c5d622e2d61be2ca89",
         x86_64_linux: "3996e311aa2afc7566252aee57776bf5ff5957a1d04a04582c02ddcb7320b91e"

  on_macos do
    app "Mechvibes.app"

    postflight_steps do
      run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
    end

    zap trash: [
          "~/Library/Application Support/Mechvibes",
          "~/Library/Caches/com.hainguyents13.mechvibesdx",
          "~/Library/Preferences/com.electron.mechvibes.plist",
          "~/Library/Preferences/com.hainguyents13.mechvibesdx.plist",
          "~/Library/Saved Application State/com.electron.mechvibes.savedState",
          "~/Library/WebKit/com.hainguyents13.mechvibesdx",
        ],
        rmdir: "~/mechvibes_custom"
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "mechvibes-#{version}-x86_64.AppImage", target: "Mechvibes.AppImage"

    zap trash: "~/.config/mechvibes"
  end

  url "https://github.com/hainguyents13/mechvibes/releases/download/v#{version}/mechvibes-#{version}#{os}-#{arch}.#{url_end}"
  name "Mechvibes"
  desc "Play mechanical keyboard sounds as you type"
  homepage "https://mechvibes.com/"
end
