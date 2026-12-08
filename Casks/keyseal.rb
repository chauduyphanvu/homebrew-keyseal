cask "keyseal" do
  version "2.2.0"
  sha256 "78c489518a5e3ff0e8ef0335975364cae77684b46b79f869fd108471447e46a6"

  url "https://github.com/chauduyphanvu/keyseal/releases/download/v#{version}/Keyseal-#{version}.dmg"
  name "Keyseal"
  desc "Text expander with an encrypted snippet vault"
  homepage "https://keyseal.app"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Keyseal.app"
  binary "#{appdir}/Keyseal.app/Contents/Helpers/ks"

  zap trash: [
    "~/Library/Application Support/Keyseal",
    "~/Library/Input Methods/KeysealInput.app",
    "~/Library/Preferences/app.keyseal.Keyseal.plist",
  ]
end
