cask "keyseal" do
  version "2.3.0"
  sha256 "d112cf9e200f50e2f07e11989a504604585e3bdda75cbb69a852a4b47baf63f4"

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
