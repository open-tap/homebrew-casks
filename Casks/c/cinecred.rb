cask "cinecred" do
  arch arm: "arm64", intel: "x86_64"
  url_end = on_system_conditional macos: "pkg", linux: "appimage"

  version "1.9.2"
  sha256 arm:          "1adbf4c9e20d613208b922b8134352a262413f805a4bd37e385cad58fc941d9e",
         intel:        "1b43fe9bc115e19e1a50462a21d7ef2c3faaea223496203ff870cf40aa4028ae",
         x86_64_linux: "5c4ecbc053ed85f36ee11490412a4fd2f6115d0cb1d2f34a05870e025cb007d0"

  on_macos do
    pkg "cinecred-#{version}-#{arch}.pkg"

    postflight_steps do
      run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
    end

    uninstall pkgutil: "Cinecred"

    zap trash: [
      "~/Library/Application Support/Cinecred",
      "~/Library/Application Support/CrashReporter/Cinecred_*.plist",
      "~/Library/Preferences/Cinecred.plist",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "cinecred-#{version}-x86_64.appimage", target: "Cinecred.AppImage"

    zap trash: "~/.config/cinecred"
  end

  url "https://cinecred.com/dl/#{version}/cinecred-#{version}-#{arch}.#{url_end}"
  name "Cinecred"
  desc "Film credits editor and renderer"
  homepage "https://cinecred.com/"

  livecheck do
    url "https://cinecred.com/dl/api/v1/components"
    strategy :json do |json|
      json["components"]&.map { |item| item["version"] }
    end
  end
end
