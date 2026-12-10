cask "klipra" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.6"
  sha256 arm:   "a5bf323f4e5bc6b9c682f423ddcce6167e3aa187906cffe42e54bc668da370d7",
         intel: "0ac3706d5bb9104706c270df95768ad33f639dac3f5106922f05e8d760de2eed"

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
