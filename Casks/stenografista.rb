cask "stenografista" do
  version "1.19.0"
  sha256 "6651d51cb29e18184d694393f2531be1abdd9cfa0377f38804fc7bcb08223388"

  url "https://dl.stenografista.com/Stenografista-v#{version}.dmg"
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
