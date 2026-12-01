class Solti < Formula
  desc "Solti Platform CLI — schedule and run asynchronous workloads without managing infrastructure"
  homepage "https://solti.run"
  version "0.3.2"

  on_arm do
    url "https://github.com/trysolti/homebrew-tap/releases/download/v0.3.2/solti-0.3.2-darwin-arm64.tar.gz"
    sha256 "9ffa5b517fe19664dca69a5af7aad4bea7d4e309d247fd1efa252f5341ad3295"
  end

  on_intel do
    url "https://github.com/trysolti/homebrew-tap/releases/download/v0.3.2/solti-0.3.2-darwin-x64.tar.gz"
    sha256 "98b74697504ac2d3dcdd4bbdfea19f7f05940514e62e25b5992355e6c68013c3"
  end

  def install
    bin.install "solti"
  end

  test do
    system "#{bin}/solti", "--version"
  end
end
