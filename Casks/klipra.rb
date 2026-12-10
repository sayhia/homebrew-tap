cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.3"
  sha256 arm:   "f8b3977f496c69db8c3be0eac3c64270ee5e16849ee717174872e6a85997eaf8",
         intel: "0a75d251455a35a7e00fa61286e44d9327e2c89da6d39dd98cf06cd30a6c0cf5"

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
