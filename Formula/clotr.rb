class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.110.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "d4385cc2c81655f02abba4ec6160750ddf4b515a2a769c94cf55b3ad8ec72ed2"
    sha256 cellar: :any_skip_relocation, ventura:       "74b2e40a580ab5b3e2c35f861f67f7ba22351db606f83f8869ece5bc1597bb98"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "b019fd92d215ce737917e98a5df483a9c24f142a36fbe23590cc4d81e36e76b9"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bbece3a44e90ef97c0eb626892010b915c349739c2ca5b41b79f54c3aa362d03"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.1/clotr_0.110.1_darwin_arm64.tar.gz"
      sha256 "395ec08d65ea272faa9d0907ac2e01f9dd4b7d052fdfcb9b24095825a29ec9fd"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.1/clotr_0.110.1_darwin_amd64.tar.gz"
      sha256 "e558d06ef95385694b4fa4517b04f61736b8281ad92b31f5caa3f0ac3b5e204d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.1/clotr_0.110.1_linux_arm64.tar.gz"
      sha256 "1cc23478a3ffdbb80db5c170c43869f2cd5a88de35be1d1029d26ee9fa132c4e"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.1/clotr_0.110.1_linux_amd64.tar.gz"
      sha256 "536280e143e30262468cabb7fd9c829dcdf8990c9a575c8b0eb475122b59e01f"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
