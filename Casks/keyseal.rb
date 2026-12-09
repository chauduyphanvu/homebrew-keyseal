cask "keyseal" do
  version "2.2.1"
  sha256 "db34d1151f757217ef3d71e2acc0781541f700b89b8feebe0a8931ac80d17c49"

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
