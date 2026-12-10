cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.1"
  sha256 arm:   "6f4542615d4a80d46f1125e07961dfb8cd3f97f585b04883a481c52d19e34fc3",
         intel: "540ae34645a63cde094ec9e6af68dd70d3816e5eafdfe9b5cdd8d88432dfb72b"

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
