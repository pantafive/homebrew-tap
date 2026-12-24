cask "gitika" do
  version "0.1.1"
  sha256 "b610ac1cad0bd213343bf642f3c130f3b64b137b1a6946a1849776c633459439"

  url "https://github.com/pantafive/gitika/releases/download/v#{version}/Gitika-#{version}.dmg"
  name "Gitika"
  desc "GitHub and GitLab notifications that wake coding agents and show what needs you"
  homepage "https://gitika.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Gitika.app"

  uninstall quit: "app.gitika"

  zap trash: [
    "~/.config/gitika",
    "~/Library/Application Support/gitika",
    "~/Library/Caches/app.gitika",
    "~/Library/HTTPStorages/app.gitika",
    "~/Library/Preferences/app.gitika.plist",
    "~/Library/WebKit/app.gitika",
  ]

  caveats <<~EOS
    Gitika requires macOS 13.3 or later.

    Claude Code and Codex call Gitika from their hooks. Before uninstalling, open
    Settings → AI agents in Gitika and press Disconnect for each connected agent.
  EOS
end
