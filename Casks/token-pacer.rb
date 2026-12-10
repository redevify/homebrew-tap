cask "token-pacer" do
  version "1.4.3"
  sha256 "ab0e2bc18f71bb4fc45dd61cfbf7e4251eaed2608c4f4c5bf814c1c4f927bad3"

  url "https://github.com/huyyb/token-pacer/releases/download/v#{version}/TokenPacer-#{version}.dmg"
  name "Token Pacer"
  desc "Claude Code and Codex usage in the notch"
  homepage "https://tokenpacer.com/"

  livecheck do
    url "https://tokenpacer.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "TokenPacer.app"

  zap trash: [
    "~/Library/Application Support/TokenPacer",
    "~/Library/Preferences/com.redevify.token-pacer.plist",
  ]
end
