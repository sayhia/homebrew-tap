cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.0"
  sha256 arm:   "48698c580f15f02073233711be61cb9b738ebb4b19614938c7090f05d0a1be2f",
         intel: "cd9dc9b84051eb352fd9b478ed51917128f9c3ef82b60202aef71d38598292a5"

  url "https://github.com/sayhia/klipra/releases/download/v#{version}/Klipra-#{version}-macOS-#{arch}.dmg"
  name "Klipra"
  desc "Native local-first macOS visual clipboard, Dynamic Island Notch Shelf & FIFO paste queue"
  homepage "https://github.com/sayhia/klipra"

  depends_on macos: ">= :sonoma"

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
