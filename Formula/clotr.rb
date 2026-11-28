class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.97.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "75f9f118073cb105115637518f8c8ee5cb27dad31a47c0a8af168d2dcd632ae4"
    sha256 cellar: :any_skip_relocation, ventura:       "5dd8f18257526573e19365d522658d35a5f6387f85d657914bdfef55207b65b5"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "5cb69a39c0de3885bf833cbfa545b90eed72ab1a6f4bac0a5ec9202fb84e2c72"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b2d02369390cb79a7b7cc24c43ae2d86761257fd34060ba0e8eab833d03efc7c"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.0/clotr_0.97.0_darwin_arm64.tar.gz"
      sha256 "954fd318899383932c9540c0607e542ba10a5fae65c6e66ccb71a866d8544d4c"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.0/clotr_0.97.0_darwin_amd64.tar.gz"
      sha256 "e43ba809ec78ffbef48465351f31bc2d90cd5386a4bc002ff49172c2304803ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.0/clotr_0.97.0_linux_arm64.tar.gz"
      sha256 "95323dc6771cc4e7e986d2b2a42ccc676122b7a3e8bcb12990b29523410acbd9"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.0/clotr_0.97.0_linux_amd64.tar.gz"
      sha256 "8e40b0180a028d0faf0979348856ea7e10bdae85ef50ae349f729aa49c2b1699"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
