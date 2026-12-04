cask "pinora" do
  version "0.6.4"
  sha256 "62d36e3ddded3f8bb6ed9b16ba947fa7767ed621d68301d3ccfec9b2f2a348fe"

  url "https://github.com/KnowSky404/Pinora/releases/download/v#{version}/Pinora-#{version}-macos-arm64.dmg"
  name "Pinora"
  desc "Local screenshot, annotation, pinning and OCR tool"
  homepage "https://github.com/KnowSky404/Pinora"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Pinora.app"

  uninstall quit: "com.knowsky404.pinora"

  preflight do
    raise "Pinora requires macOS 12.3 or newer" if MacOS.version < MacOSVersion.new("12.3")
  end

  caveats do
    <<~EOS
      Disable launch at login in Pinora before uninstalling.
    EOS
  end
end
