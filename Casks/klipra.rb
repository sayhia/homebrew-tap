cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.9.0"
  sha256 arm:   "534619f9c55e6858d193d7631554ae6280e38545e3c42740b4c64aaba289293b",
         intel: "a676325be09e2437f1f069f0142429bb9bc0b9689364de1b7a3ee1811aeddf52"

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
