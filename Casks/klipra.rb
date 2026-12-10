cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.7.0"
  sha256 arm:   "d6ad3cd37b977e6610e3a12ef52d10a7a199ea47fdd02f0ff12e9ce667e6dbb3",
         intel: "20c1445078886816e5c52c1b5140c53b23f47db8db831500feaed758c3076cee"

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
