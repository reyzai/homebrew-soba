cask "soba" do
  arch arm: "aarch64", intel: "x64"

  version "0.8.2"
  sha256 arm:   "cdcfda5afe4e6a4b0a664d2cdd1416b6fb8ffb443319a5d2e2b24f987edc91c0",
         intel: "e498818201dabbd40a933fceb969ae87a3c763b5207e13f0aaabe1d884b6cdd3"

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
