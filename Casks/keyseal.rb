cask "keyseal" do
  version "2.2.3"
  sha256 "3cf5d0d5b9541c78225c2812221908ad970a9e6befb75d2009a0f0c32e053bf1"

  url "https://github.com/chauduyphanvu/keyseal/releases/download/v#{version}/Keyseal-#{version}.dmg"
  name "Keyseal"
  desc "Text expander with an encrypted snippet vault"
  homepage "https://keyseal.app"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Keyseal.app"
  binary "#{appdir}/Keyseal.app/Contents/Helpers/ks"

  zap trash: [
    "~/Library/Application Support/Keyseal",
    "~/Library/Input Methods/KeysealInput.app",
    "~/Library/Preferences/app.keyseal.Keyseal.plist",
  ]
end
