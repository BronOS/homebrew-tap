cask "agentloft" do
  version "0.11.3"
  sha256 "b26fb724e50b11a93463b352563e51632e467ac1701ad5dca293ed293f6e107a"

  url "https://github.com/BronOS/agentloft/releases/download/v#{version}/agentloft-#{version}-mac-arm64.dmg"
  name "agentloft"
  desc "Projects, terminals and coding agents that keep running"
  homepage "https://github.com/BronOS/agentloft"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "agentloft.app"
  binary "#{appdir}/agentloft.app/Contents/Resources/agentloft/aloft"

  # Only with --zap: the projects' list, the plugins and the sign-ins are in the first folder.
  zap launchctl: "dev.agentloft.daemon",
      trash:     [
        "~/Library/Application Support/agentloft",
        "~/Library/Caches/agentloft",
        "~/Library/LaunchAgents/dev.agentloft.daemon.plist",
        "~/Library/Logs/agentloft",
        "~/Library/Preferences/dev.agentloft.app.plist",
        "~/Library/Saved Application State/dev.agentloft.app.savedState",
      ]

  caveats <<~EOS
    agentloft goes on in the background when the app is closed. After an upgrade the app asks before
    it restarts it. Before you uninstall, run: aloft service uninstall
  EOS
end
