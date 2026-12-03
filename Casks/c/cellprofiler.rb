cask "cellprofiler" do
  version "4.2.9"
  sha256 "cd55f2b565b5cc39e90c767a58d86fa37538c29a1169120af581c1421fd3ca64"

  url "https://github.com/CellProfiler/CellProfiler/releases/download/v#{version}/CellProfiler-macOS-#{version}.zip"
  name "CellProfiler"
  desc "Open-source application for biological image analysis"
  homepage "https://cellprofiler.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "CellProfiler.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall quit: "org.cellprofiler.CellProfiler"

  zap trash: [
    "~/Library/Caches/org.cellprofiler.CellProfiler",
    "~/Library/Preferences/CellProfilerLocal.cfg",
    "~/Library/Preferences/org.cellprofiler.CellProfiler.plist",
    "~/Library/Saved Application State/org.cellprofiler.CellProfiler.savedState",
    "~/Library/Webkit/org.cellprofiler.CellProfiler",
  ]
end
