# Homebrew cask. Yayın için muhammedokanalageyik/homebrew-tap deposuna kopyalanır:
#   brew tap muhammedokanalageyik/tap && brew trust muhammedokanalageyik/tap && brew install --cask nutmeg
cask "nutmeg" do
  version "0.4.0"
  sha256 "bd836cc842fdde56f6d9b2c6e3b828a9e19e5e006b704bfdc635051234f7da37"

  url "https://github.com/muhammedokanalageyik/nutmeg-releases/releases/download/v#{version}/Nutmeg-#{version}.dmg"
  name "Nutmeg"
  desc "Menu bar squirrel that watches memory and disk and cleans up safely"
  homepage "https://github.com/muhammedokanalageyik/nutmeg-releases"

  depends_on macos: :sonoma

  app "Nutmeg.app"
  binary "#{appdir}/Nutmeg.app/Contents/Resources/nutmeg"

  uninstall quit: "app.nutmeg.Nutmeg"

  zap trash: [
    "~/.nutmeg",
    "~/Library/Preferences/app.nutmeg.Nutmeg.plist",
  ]

  caveats <<~EOS
    Nutmeg is not notarized yet. If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine "#{appdir}/Nutmeg.app"
  EOS
end
