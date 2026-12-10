cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.0"
  sha256 arm:   "4d9c6ed6ee451c331fdc785de65dab024289870488597b5bb131a21136b80d1f",
         intel: "c147228b01d5b9b915c9be0da178e9408fac5542c99af42b55cadb683919983d"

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
