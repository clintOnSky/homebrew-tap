cask "trapeze" do
  version "1.0.0"
  sha256 "5f1b1bb536c30f8c8fc08f23bfe4e0454199a40d52fe87826d059aa06b786dca"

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
