cask "reach" do
  version "1.9.12"
  sha256 "5d657e58cccacbd4d2f1f20a4e54a7b2e62058170a95d5ed0f8d2a1f91a54835"

  url "https://github.com/clintOnSky/reach/releases/download/v#{version}/Reach.dmg"
  name "Reach"
  desc "See and control your computer from a phone or TV"
  homepage "https://github.com/clintOnSky/reach"

  depends_on macos: :sonoma

  app "Reach.app"

  uninstall quit: "com.reach.companion"

  zap trash: [
    "~/Library/Application Support/Reach",
    "~/Library/Logs/Reach.log",
    "~/Library/Preferences/com.reach.companion.plist",
  ]
end
