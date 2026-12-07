class Solti < Formula
  desc "Solti Platform CLI — schedule and run asynchronous workloads without managing infrastructure"
  homepage "https://solti.run"
  version "0.4.0"

  on_arm do
    url "https://github.com/trysolti/homebrew-tap/releases/download/v0.4.0/solti-0.4.0-darwin-arm64.tar.gz"
    sha256 "23c1ca61b41735450dc441c17f45e689eb0f522a26e25c4bdb51cdb3a668e469"
  end

  on_intel do
    url "https://github.com/trysolti/homebrew-tap/releases/download/v0.4.0/solti-0.4.0-darwin-x64.tar.gz"
    sha256 "53a010f9fc02426c0fbf84ec079c80c6395656154804c21bd68ce29b16bba706"
  end

  def install
    bin.install "solti"
  end

  test do
    system "#{bin}/solti", "--version"
  end
end
