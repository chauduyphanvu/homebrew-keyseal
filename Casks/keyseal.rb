cask "keyseal" do
  version "2.2.2"
  sha256 "9da009c707d680e9b3d709667221e8253d587ffb3862d41c8179c34d638789a5"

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
