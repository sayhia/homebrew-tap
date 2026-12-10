cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.0"
  sha256 arm:   "bdf3d437957ffb80e0ef4006e5357f026d169e364c0a8acef16d4845d25139b4",
         intel: "a6c13f2440d3e83073cd7514a615fc41fd0a39d43798781a451b8efe47de9973"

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
