cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.1"
  sha256 arm:   "8267f3a19336a44d9e37d79f55b5e7347b2e1a03bcda30a50fb399d91db6bf69",
         intel: "e690bfbed655fc9ab029fde9b78b7306a1dee705fb26b9883b76486aaed2ba0c"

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
