class Solti < Formula
  desc "Solti Platform CLI — schedule and run asynchronous workloads without managing infrastructure"
  homepage "https://solti.run"
  version "0.3.3"

  on_arm do
    url "https://github.com/trysolti/homebrew-tap/releases/download/v0.3.3/solti-0.3.3-darwin-arm64.tar.gz"
    sha256 "d03a026a6f795532f5882d4e76e9fbdfe2e3e17808930e25d8bb18f6ac3719af"
  end

  on_intel do
    url "https://github.com/trysolti/homebrew-tap/releases/download/v0.3.3/solti-0.3.3-darwin-x64.tar.gz"
    sha256 "33318d467c81dbbdf9b5cb6a33e5061d8c277b681773f794c2039d6074aa8605"
  end

  def install
    bin.install "solti"
  end

  test do
    system "#{bin}/solti", "--version"
  end
end
