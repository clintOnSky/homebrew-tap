cask "reach" do
  version "1.9.14"
  sha256 "8b48f8a0a2ceb3811b4d65ed9b3f1805033749ddad2b3abcbc1776468ab360c7"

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
