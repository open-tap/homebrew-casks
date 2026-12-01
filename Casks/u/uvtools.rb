cask "uvtools" do
  arch arm: "arm64", intel: "x64"
  os macos: "osx", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "7.2.0"
  sha256 arm:          "cf16739397ec83395c86f31a5c4ec5670d45953b7ee72613935cbb72dac0eb16",
         intel:        "e04a8f0988b96a3b7d76a4e804d4911ff40d9b8cc7cb9d41d170ac818e8851a9",
         arm64_linux:  "270ca9b694e084a51b48749a7af0e5ec34f30e3ba36a5bee09262e48acb90a14",
         x86_64_linux: "16fa7e0740f6e9221a36f4894daf5f31385619309c79ab933dae0c09cae939b3"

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
  end

  url "https://github.com/sn4k3/UVtools/releases/download/v#{version}/UVtools_#{os}-#{arch}_v#{version}.#{url_end}"
  name "UVtools"
  desc "MSLA/DLP, file analysis, calibration, repair, conversion and manipulation"
  homepage "https://github.com/sn4k3/UVtools"

  auto_updates true
end
