cask "keyseal" do
  version "1.1.0"
  sha256 "9a2fe2148a970367b4054618145d1278084438ca16ab89b2571075b9e2345aa5"

  url "https://github.com/chauduyphanvu/keyseal/releases/download/v#{version}/Keyseal-#{version}.dmg"
  name "Keyseal"
  desc "Text expander with an encrypted snippet vault"
  homepage "https://keyseal.app"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Keyseal.app"

  zap trash: [
    "~/Library/Application Support/Keyseal",
    "~/Library/Input Methods/KeysealInput.app",
    "~/Library/Preferences/app.keyseal.Keyseal.plist",
  ]
end
