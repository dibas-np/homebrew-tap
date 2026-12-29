cask "jugular" do
  version "0.1.1"
  sha256 "e8dba452d84062818e07fd32dd6f8c0ebdefe15e53c4d16032f1b5eb37c26581"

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
