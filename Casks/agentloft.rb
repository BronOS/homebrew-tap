cask "agentloft" do
  version "0.1.0"
  sha256 "18327aeaef3b7f1cdf9083e6ba6c29140728b880b92f63d35c033ee03f094135"

  url "https://github.com/BronOS/agentloft/releases/download/v#{version}/agentloft-#{version}-mac-arm64.dmg"
  name "agentloft"
  desc "Projects, terminals and coding agents that keep running"
  homepage "https://github.com/BronOS/agentloft"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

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
    The app is not notarised, so the first time you open it macOS asks you to allow it. If it offers
    no way to, use System Settings > Privacy & Security > "Open Anyway".

    agentloft goes on in the background when the app is closed. After an upgrade the app asks before
    it restarts it. Before you uninstall, run: aloft service uninstall
  EOS
end
