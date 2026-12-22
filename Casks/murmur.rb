cask "murmur" do
  version "1.4.3"
  sha256 "cda8691a99d9ca281bd3574bd57b112c9141a7a26ab0d7883532c024fcc86ca8"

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
