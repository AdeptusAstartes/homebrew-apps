cask "tapcap" do
  version "0.9.0"
  sha256 "53c6ab47902d4c21e2ac9ec2931081527fd863b034f74005279760017b54b5c3"

  url "https://github.com/AdeptusAstartes/TapCap/releases/download/#{version}/TapCap-#{version}.dmg"
  name "TapCap"
  desc "Draws the touches in recordings of the iOS Simulator and Android emulator"
  homepage "https://github.com/AdeptusAstartes/TapCap"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "TapCap.app"
  binary "#{appdir}/TapCap.app/Contents/Helpers/tapcap"

  zap trash: [
    "~/Library/Application Support/TapCap",
    "~/Library/Caches/TapCap",
    "~/Library/Preferences/com.nativitymobile.tapcap.plist",
  ]
end
