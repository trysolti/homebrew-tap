class Solti < Formula
  desc "Schedule and run asynchronous workloads without managing infrastructure"
  homepage "https://solti.run"

  # Self-contained bun-compiled binaries attached to the tap's own releases.
  on_macos do
    on_arm do
      url "https://github.com/trysolti/homebrew-tap/releases/download/v0.5.0/solti-0.5.0-darwin-arm64.tar.gz"
      sha256 "bf77a2e24be2e5e3eac92c555725f9a47510ef599c230b4def5fe9f43ea49cee"
    end
    on_intel do
      url "https://github.com/trysolti/homebrew-tap/releases/download/v0.5.0/solti-0.5.0-darwin-x64.tar.gz"
      sha256 "11e002602693bacb20698892e57ca52dcc3901cc21e9c6b9b10fdccaa48b215d"
    end
  end

  # Since 0.5.0 the tap's release also ships bun-compiled Linux tarballs
  # (same `bun build --compile` method as the darwin ones), so Linux installs
  # the frozen binary directly and no longer needs the brewed Node runtime.
  on_linux do
    on_arm do
      # URL version detection misreads the trailing arch token (-arm64) as
      # version "64" on some Homebrew releases; pin it explicitly.
      version "0.5.0"
      url "https://github.com/trysolti/homebrew-tap/releases/download/v0.5.0/solti-0.5.0-linux-arm64.tar.gz"
      sha256 "53041454420aec907693017b0a35313e44267b3e64a44fda6ca96696af96c954"
    end
    on_intel do
      # URL version detection misreads the trailing arch token (-x64) as
      # version "64" on some Homebrew releases; pin it explicitly.
      version "0.5.0"
      url "https://github.com/trysolti/homebrew-tap/releases/download/v0.5.0/solti-0.5.0-linux-x64.tar.gz"
      sha256 "db0769fbf23bc12cbfe1562bae726f13fc1ed09795fce749ec4ab6111cdae458"
    end
  end

  def install
    bin.install "solti"
  end

  test do
    system bin/"solti", "--version"
  end
end
