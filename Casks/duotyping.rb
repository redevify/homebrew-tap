cask "duotyping" do
  version "1.10.0"
  sha256 "55af837bb0b50724998e57ce04bc99f7ba0e17785d7df2ee8d6a37a5c28b65e2"

  url "https://download.duotyping.com/v#{version}/55af837bb0b5/duotyping-#{version}.dmg"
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
