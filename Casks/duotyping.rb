cask "duotyping" do
  version "1.9.0"
  sha256 "719191b0bcd7a93d4a757fdaf81da9b2f64cff4a1705c8effed33910cf6b5766"

  url "https://download.duotyping.com/v#{version}/719191b0bcd7/duotyping-#{version}.dmg"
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
