# Published by riptide-macos-driver release.
cask "riptide-macos-driver" do
  version "0.3.0"
  sha256 "af0f186d54500026a430d10f322125aa84e94b558832863103ca20ca95da60dd"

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
