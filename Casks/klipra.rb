cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.2"
  sha256 arm:   "b28a536f8e17075433f8ea6a99b560eff708603dcbf9616b074657c33374a0d3",
         intel: "19826d9cf391553d702be64aba54e01eaf11dc08e0db6bc1e1e63426248c3c39"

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
