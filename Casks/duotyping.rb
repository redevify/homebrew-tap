cask "duotyping" do
  version "1.12.0"
  sha256 "4ba5d024a07380793ea0dfd8b27abc0aef603d38edc11918d523ae928aa19dd5"

  url "https://download.duotyping.com/v#{version}/4ba5d024a073/duotyping-#{version}.dmg"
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
