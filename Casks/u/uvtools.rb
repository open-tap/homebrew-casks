cask "uvtools" do
  arch arm: "arm64", intel: "x64"
  os macos: "osx", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "7.2.4"
  sha256 arm:          "b4bd6425ed97f052a0eae7d8f043bdf69da8faf5efbd20189fd8726e5264f18e",
         intel:        "e6dcd854efca54193addf85e644e52e2b349ea71a97eb1114987c69902f882bd",
         arm64_linux:  "8d8684225e95f0e654022c38e9cb1f348e7f02f697c42bd7d70eba3b0f8268b1",
         x86_64_linux: "ba5ba990d67b366e4d35d9a9de7b4d9f88899163415e882da44cf0da66e9ac10"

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
