cask "duotyping" do
  version "1.8.0"
  sha256 "fda27cab7b82099fead93017f0e73409d91336763351f06ddc7e9f76dd74e62d"

  url "https://download.duotyping.com/v#{version}/fda27cab7b82/duotyping-#{version}.dmg"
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
