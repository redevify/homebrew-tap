cask "duotyping" do
  version "1.7.0"
  sha256 "cf738cd9908621c6f9313cebb80e3944b5f19b021d443d910d21e6ed2b9afdc3"

  url "https://download.duotyping.com/v#{version}/cf738cd99086/duotyping-#{version}.dmg"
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
