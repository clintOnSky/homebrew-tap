cask "reach" do
  version "1.9.15"
  sha256 "397af194b1d5936d588cef2c63ef313d6851468fc745622572b726755781d267"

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
