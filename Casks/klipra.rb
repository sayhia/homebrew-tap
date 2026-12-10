cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.0"
  sha256 arm:   "bc45f966b830fa92cd34abb19224c450a1bed0856cf5d01ab2b3c95341eb9073",
         intel: "6c0d8fb221a97005ad13439cd64e2d3a60658c66c6ee51ca98403ac0c53a120c"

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
