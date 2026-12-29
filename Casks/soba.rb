cask "soba" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "cc14bbb05dcb40e95365d690185ba5bb48f0b99f008b609279715bb536d5636d",
         intel: "c1415a0e663502aa85eeb479723c9337a101ac8db9e03bbbbba21afc29755929"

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
