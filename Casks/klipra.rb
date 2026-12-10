cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.5"
  sha256 arm:   "ebb5cc3c3ed50301682b6c182d5dc0948761f92b064c1ad95cb30a7af2b6c532",
         intel: "1c1c7ea48bb97943a55e62dfa7905e18744a347b443863098c0a13d0e046462d"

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
