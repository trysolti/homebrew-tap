class Solti < Formula
  desc "Solti Platform CLI — schedule and run asynchronous workloads without managing infrastructure"
  homepage "https://solti.run"
  version "0.4.1"

  on_arm do
    url "https://github.com/trysolti/homebrew-tap/releases/download/v0.4.0/solti-0.4.1-darwin-arm64.tar.gz"
    sha256 "bf32b93475ef55cf7fa3b6aa523a7e95910423a7e7456579a1287d6e617d922f"
  end

  on_intel do
    url "https://github.com/trysolti/homebrew-tap/releases/download/v0.4.0/solti-0.4.1-darwin-x64.tar.gz"
    sha256 "570347cd395df7e70bb4e3f4d093a17aba7fd3316bf12860e08e02ceddd1ff45"
  end

  def install
    bin.install "solti"
  end

  test do
    system "#{bin}/solti", "--version"
  end
end
