# Published by riptide-macos-driver release.
cask "riptide-macos-driver" do
  version "0.2.2"
  sha256 "2738039cacd5ec0be2ffde4b08bb5c704bfed1f3988352a1b7490d87dab68067"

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
