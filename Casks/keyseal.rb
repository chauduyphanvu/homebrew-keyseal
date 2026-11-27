cask "keyseal" do
  version "1.0.0"
  sha256 "501a2cea7f5a30916159a3d883e6ab0497b1eb3012754ec2591af6a76bbc0729"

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
