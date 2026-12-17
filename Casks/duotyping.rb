cask "duotyping" do
  version "1.12.1"
  sha256 "049bb190369a236d74e31e8335ad3f67c453b2a79749e82895a45f2647f1e26b"

  url "https://download.duotyping.com/v#{version}/049bb190369a/duotyping-#{version}.dmg"
  name "DuoTyping"
  desc "Your AI writing companion"
  homepage "https://duotyping.com/"

  livecheck do
    url "https://download.duotyping.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "DuoTyping.app"

  zap trash: [
    "~/Library/Application Support/com.redevify.duotyping",
    "~/Library/Application Support/DuoTyping",
    "~/Library/Preferences/com.redevify.duotyping.plist",
  ]
end
