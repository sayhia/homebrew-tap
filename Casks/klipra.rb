cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.1"
  sha256 arm:   "381ffd67dea8687c4cb17edd049f4249217cf25d171e06e6a0e1faa0b59f5880",
         intel: "efef5aae6e16417e2282845807fbef2d0e3a117c64f0a4390ff95ec4f627ca3a"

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
