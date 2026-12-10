cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.0"
  sha256 arm:   "f292cde86b2703a989d3e28bfc4e754a8b98ebb0bbefbcbe86a34c9037850bb8",
         intel: "fdf44f851260cf72fdbde611c372a4fbc1b6f1dcd9b850db7f6e6b0e5ca8ff6b"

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
