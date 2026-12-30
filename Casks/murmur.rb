cask "murmur" do
  version "1.4.4"
  sha256 "903d4c79841dedd66a49ab1652c52ed231fd11362bd7ace104d51f356c2b5321"

  url "https://github.com/clintOnSky/murmur/releases/download/v#{version}/Murmur.dmg"
  name "Murmur"
  desc "Hold-to-talk dictation that runs entirely on your computer"
  homepage "https://github.com/clintOnSky/murmur"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Murmur.app"

  uninstall quit: "local.murmur.dictation"

  zap trash: [
    "~/Library/Application Support/Murmur",
    "~/Library/Preferences/local.murmur.dictation.plist",
  ]
end
