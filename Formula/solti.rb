class Solti < Formula
  desc "Schedule and run asynchronous workloads without managing infrastructure"
  homepage "https://solti.run"

  # macOS: self-contained bun-compiled binaries attached to the tap's release.
  on_macos do
    on_arm do
      url "https://github.com/trysolti/homebrew-tap/releases/download/v0.4.1/solti-0.4.1-darwin-arm64.tar.gz"
      sha256 "bf32b93475ef55cf7fa3b6aa523a7e95910423a7e7456579a1287d6e617d922f"
    end
    on_intel do
      url "https://github.com/trysolti/homebrew-tap/releases/download/v0.4.1/solti-0.4.1-darwin-x64.tar.gz"
      sha256 "570347cd395df7e70bb4e3f4d093a17aba7fd3316bf12860e08e02ceddd1ff45"
    end
  end

  # Linux: the tap's release ships no Linux tarballs yet (solti-cli's
  # release.yml only compiles bun-darwin targets), so fall back to the npm
  # dist of the same version (compiled JavaScript) on the brewed Node
  # runtime (>= 20); the darwin binaries bundle their runtime instead.
  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@solti/cli/-/cli-0.4.1.tgz"
      sha256 "b359798b0be282518000584620dfb2d7c1d68d668c310a477008bd2799d50a0c"
    end
    on_intel do
      url "https://registry.npmjs.org/@solti/cli/-/cli-0.4.1.tgz"
      sha256 "b359798b0be282518000584620dfb2d7c1d68d668c310a477008bd2799d50a0c"
    end
    depends_on "node"

    resource "commander" do
      url "https://registry.npmjs.org/commander/-/commander-14.0.2.tgz"
      sha256 "09106ecd2c62a34c8bc466d5b46096e383e474af120a6295dcd0473e45b6c2f1"
    end

    resource "yaml" do
      url "https://registry.npmjs.org/yaml/-/yaml-2.9.1.tgz"
      sha256 "4ef6c54cf559b8a207b7b518378230805a1c84af239b14960e8c67c7d59de5d3"
    end
  end

  def install
    if OS.mac?
      bin.install "solti"
    else
      # npm tarballs have a single `package/` root; brew stages with the cwd
      # inside it, but detect the layout defensively.
      root = if (buildpath/"package").directory?
        buildpath/"package"
      else
        buildpath
      end
      libexec.install root/"package.json"
      libexec.install root/"dist"
      resource("commander").stage do
        (libexec/"node_modules/commander").install Dir["*"]
      end
      resource("yaml").stage do
        (libexec/"node_modules/yaml").install Dir["*"]
      end
      (bin/"solti").write <<~EOS
        #!/bin/bash
        exec "#{formula_opt_bin("node")}/node" "#{libexec}/dist/index.js" "$@"
      EOS
    end
  end

  test do
    system bin/"solti", "--version"
  end
end
