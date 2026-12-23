cask "trapeze" do
  version "1.1.0"
  sha256 "60356809aae53bf1c538185a5aa69e7f968f0a0bdb4e39b2cbbac543a985aeee"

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
