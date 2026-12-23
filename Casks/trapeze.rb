cask "trapeze" do
  version "1.1.1"
  sha256 "0ee585babf0c3f52346a6031407d6436b09fe9ddef6eced867ea808e3f2729da"

  url "https://github.com/clintOnSky/homebrew-tap/releases/download/trapeze-#{version}/Trapeze.dmg"
  name "Trapeze"
  desc "Drag full-screen windows between monitors"
  homepage "https://github.com/clintOnSky/homebrew-tap"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Trapeze.app"

  uninstall quit: "com.clintonsky.trapeze"

  zap trash: [
    "~/Library/Logs/Trapeze.log",
    "~/Library/Preferences/com.clintonsky.trapeze.plist",
  ]
end
