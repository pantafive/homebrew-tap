cask "stenografista" do
  version "1.23.0"
  sha256 "07e77580efb226323dfbee21e93ebcdbbdc96ac9f9b4600ea0a0863f88e95844"

  url "https://github.com/pantafive/stenografista/releases/download/v#{version}/Stenografista.dmg",
      verified: "github.com/pantafive/stenografista/"
  name "Stenografista"
  desc "Local recording and transcription for meetings and audio files"
  homepage "https://stenografista.com/"

  livecheck do
    url "https://dl.stenografista.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Stenografista.app"
end
