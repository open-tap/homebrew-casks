cask "mechvibes" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "-macos"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "3.5.12"
  sha256 arm:          "fe1a42047dcaf57ca203272fda0305ccb9bb998ae15a6e4b8eb82b482fa24949",
         intel:        "78aaff68ac91b77f7fc14792062b1eeecea8b74e0b290b0dcfec1d01535c3191",
         x86_64_linux: "bfa254a1156166416b800f9b57ce0e0d49aa7bab356fc7f24a252c54122d3961"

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
