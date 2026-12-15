cask "notch" do
  version "0.1.9"
  sha256 "b9018ae511c6658adec30abef6609b161420787cd459f95afb4c4b4e66314cf6"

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
  depends_on macos: ">= :sonoma"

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
