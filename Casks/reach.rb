cask "reach" do
  version "1.9.10"
  sha256 "4a350f498283fa039bb1369c995cf441d4cbcfc95e8f5715812da38daec9cfcf"

  url "https://github.com/clintOnSky/reach/releases/download/v#{version}/Reach.dmg"
  name "Reach"
  desc "See and control your Mac from a phone or Android TV"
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
