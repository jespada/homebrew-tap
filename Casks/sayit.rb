cask "sayit" do
  version "0.4.0"
  sha256 "43af7b59384a7f1c1b4b3447092a9928374b40e0c005935b9ad229ae1414fffb"

  url "https://github.com/callebtc/sayit/releases/download/v#{version}/SayIt.dmg"
  name "Say It"
  desc "Private, local text-to-speech for Apple silicon Macs"
  homepage "https://sayit.sh/"

  livecheck do
    url "https://github.com/callebtc/sayit/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Say It.app"
  binary "#{appdir}/Say It.app/Contents/Helpers/sayit"

  uninstall quit:      "sh.sayit.mac",
            launchctl: "sh.sayit.mac.agent"

  zap trash: [
    "~/Library/Application Support/SayIt",
    "~/Library/Application Support/sh.sayit.mac",
    "~/Library/Caches/sh.sayit.mac",
    "~/Library/HTTPStorages/sh.sayit.mac",
    "~/Library/Preferences/sh.sayit.mac.plist",
  ]
end
