cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "2.2.0"
  sha256 arm:   "544d6502ac3fc7b67f15cc6563bda5ae6516aa3fcbf5df07883daf62ac6af1c1",
         intel: "05412efab2078f6a408aad4977ae1000a3954dd7f1def697af49d4e167869280"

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
