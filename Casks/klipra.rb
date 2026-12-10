cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.6.0"
  sha256 arm:   "d174652420e0162cdf06b7b279aa509f8933aff3d204d93455230ff7ca4a28dd",
         intel: "c8cfa4aa4931c47602fe7008b4063cc928c824d4022a69b21111dfa40f1672dc"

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
