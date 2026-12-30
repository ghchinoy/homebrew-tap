# Published by riptide-macos-driver release.
cask "riptide-macos-driver" do
  version "0.1.0"
  sha256 "97993d5d49eb92070c03f3a530b20c74c8ba3d3acecdce57281a18be4d86f0d2"

  url "https://github.com/ghchinoy/riptide-macos-driver/releases/download/v#{version}/riptide-macos-driver_#{version}_darwin_universal.tar.gz"
  name "Riptide macOS Driver"
  desc "Native Swift 6 macOS MCP desktop driver for Riptide (ScreenCaptureKit + AXUIElement + CGEvent)"
  homepage "https://github.com/ghchinoy/riptide-macos-driver"

  depends_on macos: ">= :sonoma"

  app "RiptideMacOSDriver.app"
  binary "#{appdir}/RiptideMacOSDriver.app/Contents/MacOS/riptide-macos-driver"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/RiptideMacOSDriver.app"]
  end

  caveats <<~EOS
    Run guided TCC setup before automating desktop apps:
      riptide-macos-driver doctor
      riptide-macos-driver setup
  EOS
end
