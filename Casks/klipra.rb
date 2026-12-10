cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.0"
  sha256 arm:   "c0f4e4cc0e9b64968763413fc5f1291be914ddbf662b680affe9f180f09d2ec6",
         intel: "477decbcfa8a14852b019a9490db4def9dbb96b5debaf0b0fe952df7d0f71e4c"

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
