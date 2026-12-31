# Published by riptide-macos-driver release.
cask "riptide-macos-driver" do
  version "0.2.1"
  sha256 "0f36fc2e7f0fff0ee030afc0c1563ff00645796ce9c1068da738c7d37e2193f0"

  url "https://github.com/ghchinoy/riptide-macos-driver/releases/download/v#{version}/riptide-macos-driver_#{version}_darwin_universal.tar.gz"
  name "Riptide macOS Driver"
  desc "Native Swift 6 macOS MCP desktop driver for Riptide (ScreenCaptureKit + AXUIElement + CGEvent)"
  homepage "https://github.com/ghchinoy/riptide-macos-driver"

  depends_on macos: :sonoma

  app "RiptideMacOSDriver.app"
  binary "#{appdir}/RiptideMacOSDriver.app/Contents/MacOS/riptide-macos-driver"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/RiptideMacOSDriver.app"]
  end

  caveats <<~EOS
    Run guided TCC setup before automating desktop apps:
      riptide-macos-driver doctor
      riptide-macos-driver setup
  EOS
end
