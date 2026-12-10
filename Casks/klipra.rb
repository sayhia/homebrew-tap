cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "2.0.0"
  sha256 arm:   "8ff988259ec725b2b39425f89f7dc2017b3cf5057c3d3acadf707375c569e5e7",
         intel: "1c8c41d027afe02fc85c9ebe5ebc5c6cf0155da45b1a0fd1743cb9c660c1f074"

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
