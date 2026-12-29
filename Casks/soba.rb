cask "soba" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "24cb3efc44d70535cc0c431891ba41cf8088008c981b5f8e3774f9770a811d3d",
         intel: "6ea93bbe367a69734d9f828411c9d3f2d90a48362a937100fcd5579baa930e97"

  url "https://github.com/reyzai/soba/releases/download/v#{version}/Soba_#{version}_#{arch}.dmg"
  name "Soba"
  desc "Shows every state of every page of a product on one board"
  homepage "https://github.com/reyzai/soba"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Soba.app"

  uninstall quit: "ai.reyz.soba"

  zap trash: [
    "~/.soba/plugin",
    "~/Library/Application Support/ai.reyz.soba",
    "~/Library/Caches/ai.reyz.soba",
    "~/Library/HTTPStorages/ai.reyz.soba",
    "~/Library/Logs/ai.reyz.soba",
    "~/Library/Preferences/ai.reyz.soba.plist",
    "~/Library/Saved Application State/ai.reyz.soba.savedState",
    "~/Library/WebKit/ai.reyz.soba",
  ]
end
