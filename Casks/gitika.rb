cask "gitika" do
  version "0.1.2"
  sha256 "355643cdf6702a4c691121b23e636cf3f50207eaa3173fa128ed5f5e8170a740"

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
