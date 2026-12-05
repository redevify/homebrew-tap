cask "duotyping" do
  version "1.11.0"
  sha256 "9ea9c674b6f5f289bfa8eedf54944a8e19d524e60f8ff5bda3609cea9dbe025b"

  url "https://download.duotyping.com/v#{version}/9ea9c674b6f5/duotyping-#{version}.dmg"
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
