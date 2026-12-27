cask "jugular" do
  version "0.1.0"
  sha256 "d992afa957044ff391d26693250ad0f54cd8648160a982430cbf2a352854f149"

  url "https://github.com/dibas-np/jugular/releases/download/v#{version}/Jugular.dmg"
  name "Jugular"
  desc "Window switcher with Dock previews"
  homepage "https://github.com/dibas-np/jugular"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Jugular.app"

  uninstall quit: "com.dibas.Jugular"

  zap trash: [
    "~/.config/jugular",
    "~/Library/Preferences/com.dibas.Jugular.plist",
  ]
end
