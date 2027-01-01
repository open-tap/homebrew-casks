cask "uvtools" do
  arch arm: "arm64", intel: "x64"
  os macos: "osx", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "7.2.5"
  sha256 arm:          "ef31e974faedf93d41b52f91d1940eddc963a52b6879ad6068fe9ecffd4f5c50",
         intel:        "ad23cc0ce6d83976df931f68256b3df48ddfaf451e6de43a78b7c54d60f60ae0",
         arm64_linux:  "513e801de7037531e593f49588026ad432f2aa838ee2d622bd752a2c9dc149af",
         x86_64_linux: "b1c8d6476c7e3cceeae8439c1523567260857093dc929e2bf49d8a3f60bbc24a"

  on_macos do
    depends_on macos: :ventura

    app "UVtools.app"

    postflight_steps do
      run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
    end

    zap trash: [
      "~/Library/Application Support/UVtools",
      "~/Library/Preferences/com.UVtools.plist",
      "~/Library/Saved Application State/com.UVtools.savedState",
    ]
  end
  on_linux do
    app_image "UVtools_linux-#{arch}_v#{version}.AppImage",
              target: "UVtools.AppImage"

    zap trash: [
      "~/.cache/UVtools",
      "~/.config/UVtools",
      "~/.local/share/UVtools",
    ]
  end

  url "https://github.com/sn4k3/UVtools/releases/download/v#{version}/UVtools_#{os}-#{arch}_v#{version}.#{url_end}"
  name "UVtools"
  desc "MSLA/DLP, file analysis, calibration, repair, conversion and manipulation"
  homepage "https://github.com/sn4k3/UVtools"

  auto_updates true
end
