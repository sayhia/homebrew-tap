cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "2.1.0"
  sha256 arm:   "bb8e8b1be42dcec479689c56780ed99cc64e2e3694800eab623a1555e9f74385",
         intel: "ce244ccd9c47ca30cc1ec2bee4b0924adca9609ce866b75e1df29ca7089e0baf"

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
