cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.4"
  sha256 arm:   "d6118b71d46322634be23127322c7aad2813c61dbc78346e61be7c851f884cda",
         intel: "cc3592b98a67316b0b97bd9c72d76ba877032c0f75b03416cec42c028df2b35b"

  url "https://github.com/sayhia/klipra/releases/download/v#{version}/Klipra-#{version}-macOS-#{arch}.dmg"
  name "Klipra"
  desc "Native local-first macOS visual clipboard, Dynamic Island Notch Shelf & FIFO paste queue"
  homepage "https://github.com/sayhia/klipra"

  depends_on macos: :sonoma

  app "Klipra.app"

  zap trash: [
    "~/Library/Application Support/Klipra",
    "~/Library/Preferences/com.local.klipra.plist",
  ]

  caveats <<~EOS
    If macOS Gatekeeper warns that Klipra is from an unidentified developer, run:
      xattr -cr /Applications/Klipra.app
  EOS
end
