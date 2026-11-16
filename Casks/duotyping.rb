cask "duotyping" do
  version "1.6.0"
  sha256 "9ea3a74ae9f38df0283cf483a2e799637a5f3c67cff5b3e4203603f19e610ce5"

  url "https://download.duotyping.com/v#{version}/9ea3a74ae9f3/duotyping-#{version}.dmg"
  name "DuoTyping"
  desc "Writing assistant that checks grammar and tone in any app"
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
