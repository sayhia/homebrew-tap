cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.2"
  sha256 arm:   "5db12a7539ae2315c5ac8a23403e0e71b6385b3323ffac15f354d88ba829dc76",
         intel: "f5ffb0d13b758159d310bdf1f196b45066e42187249a1f26f64e862d77c681bf"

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
