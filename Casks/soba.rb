cask "soba" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "47aaf6609dd1b6818b75ca4df5725a1a9de6279e213a609786cae3a3f9820631",
         intel: "c99fe25590d6c5fd714d6ab66d5c433b636918a816a876f4806238b3e71f2cd6"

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
