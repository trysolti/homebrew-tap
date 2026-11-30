class Solti < Formula
  desc "Solti Platform CLI — schedule and run asynchronous workloads without managing infrastructure"
  homepage "https://solti.run"
  version "0.3.1"

  on_arm do
    url "https://github.com/trysolti/homebrew-tap/releases/download/v0.3.1/solti-0.3.1-darwin-arm64.tar.gz"
    sha256 "d1f155f72d8cab64c2a9b0d8beb970344577d65b102e54c2c6a7a1a5c0ab9e54"
  end

  on_intel do
    url "https://github.com/trysolti/homebrew-tap/releases/download/v0.3.1/solti-0.3.1-darwin-x64.tar.gz"
    sha256 "912711b3f0923104c59e4f2e52bca23dd8a0b061bfee97f76b0d3fb6b3befab6"
  end

  def install
    bin.install "solti"
  end

  test do
    system "#{bin}/solti", "--version"
  end
end
