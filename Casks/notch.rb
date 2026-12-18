cask "notch" do
  version "0.1.13"
  sha256 "9826389f92cec0303d9378f039f674ff4aedc65350a91692eaf8d69e8b8214ad"

  url "https://github.com/ArunSiddardha/notch/releases/download/v#{version}/Notch.dmg"
  name "Notch"
  desc "Voice agent that lives in the MacBook notch"
  homepage "https://arunsiddardha.github.io/notch/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Notch.app"

  zap trash: [
    "~/.claude/skills/notch-*",
    "~/Library/Application Support/Notch",
    "~/Library/Caches/com.feynixai.notch",
    "~/Library/HTTPStorages/com.feynixai.notch",
    "~/Library/Preferences/com.feynixai.notch.plist",
    "~/Library/Saved Application State/com.feynixai.notch.savedState",
  ]
end
