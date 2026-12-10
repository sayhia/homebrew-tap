cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.0"
  sha256 arm:   "cdb15d8402d17d7baf1a8a76d7cdba3d9c9367a1a6acee0ed416fc620c2a7b6f",
         intel: "4a276990bf743c28165830f2f3a091a11f1a243081b3a53ad502abcd77acd474"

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
