cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.2"
  sha256 arm:   "57a69f686cfd4305ac8c0a4dd8e4c87b819e43d8cd6981c9d4a51bea99088987",
         intel: "591e76856a4fad0412adb1889d4f3f0ee9f3c0beaed2121a8e6e931ddd6d74cc"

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
