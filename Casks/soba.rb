cask "soba" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.1"
  sha256 arm:   "23ab97984533bbebef768efcb44fd93f6dc848dd76441cac7ec9f11890924168",
         intel: "71fc09382b83ca4f246e04e630018afe7e02dcff9b74c8fcaf755f8aa1eb0dd0"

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
