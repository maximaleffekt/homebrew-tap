cask "negpy" do
  arch arm: "arm64", intel: "x86_64"

  version "0.71.1"
  sha256 arm:   "42854b6506f99e08db829e0a7d12cc9c37bca5e6848cf06c0470d7b74169fc1b",
         intel: "1b28b3fe4832d5c315fe0bdc70b8bd1307fdad60e06a8dbf081af7eab3b1ec9b"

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
