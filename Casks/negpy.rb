cask "negpy" do
  arch arm: "arm64", intel: "x86_64"

  version "0.72.0"
  sha256 arm:   "bed87baafed4293e89d8cdb1b99ac7a8b0b67c004a144e098d4a280936307037",
         intel: "918f37f4b4b954fb8771758567e622cbcbca73b01922d5d65ab283adc45fbe60"

  url "https://github.com/marcinz606/NegPy/releases/download/#{version}/NegPy-#{version}-macOS-#{arch}.dmg"
  name "NegPy"
  desc "Tool for processing film negatives"
  homepage "https://github.com/marcinz606/NegPy"

  depends_on :macos

  app "NegPy.app"

  zap trash: [
    "~/Documents/NegPy/cache",
    "~/Documents/NegPy/edits.db",
    "~/Documents/NegPy/settings.db",
  ]
end
