cask "reach" do
  version "1.9.13"
  sha256 "96a881aae4878679bb5ae7ef913fc74b012e9f38e28a3b71a0ed023db3320f2e"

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
