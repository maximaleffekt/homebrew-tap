class Rheo < Formula
  desc "Typesetting and static site engine based on Typst"
  homepage "https://rheo.ohrg.org"
  version "0.6.4"

  url "https://github.com/freecomputinglab/rheo/archive/refs/tags/v#{version}.tar.gz"
  sha256 "0c090ef29729a3a5c2e1e3c177c4c93306552de4db23973de4f0af7667529b50"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--path", "crates/cli", "--root", prefix
  end

  test do
    system bin/"rheo", "--help"
  end
end
