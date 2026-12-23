cask "homefar" do
  version "1.10.0"
  sha256 "380c90ae250f97bc0b233bedff2eab7d79cd7ec7d886ceaee30eddf1825fcbf6"

  url "https://github.com/clintOnSky/homefar/releases/download/v#{version}/Homefar.dmg"
  name "Homefar"
  desc "See and control your computer from a phone or TV"
  homepage "https://github.com/clintOnSky/homefar"

  depends_on macos: :sonoma

  app "Homefar.app"

  uninstall quit: "com.reach.companion"

  zap trash: [
    "~/Library/Application Support/Reach",
    "~/Library/Logs/Reach.log",
    "~/Library/Preferences/com.reach.companion.plist",
  ]
end
