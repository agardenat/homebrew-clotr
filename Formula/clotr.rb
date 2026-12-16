class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.115.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "8a2afced667a087eea18778d1f1c184f036b80d902af4cf6dd0097c343aa6978"
    sha256 cellar: :any_skip_relocation, ventura:       "2457f110cab1568bf6bb52555553e7651a43ef607221d8234260a4e31af239ab"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "39e2e4051d84a98bfacf2bdb09bbfeac67706643bd1263023c3ac13ef5083dc2"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "94b04cae26ed0570bf3a341e513b4bea7d789532b6c7441ba6f567ed62afc538"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.1/clotr_0.115.1_darwin_arm64.tar.gz"
      sha256 "84207e7ada9fec19e9f2b4accc70f4e8710b35ffff3ead46a4b1a7ed0a483dea"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.1/clotr_0.115.1_darwin_amd64.tar.gz"
      sha256 "6f3c0f6a5753a647afa54acf42cf284504282df44f7602673e8081972b1170e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.1/clotr_0.115.1_linux_arm64.tar.gz"
      sha256 "560a2be5d389bf2573840c4e0ed814a69bb31a22f6a5ba919fcb954caa783cc8"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.1/clotr_0.115.1_linux_amd64.tar.gz"
      sha256 "419c6c3e5bf2ee8722752d347a7fef73141edd6c0b7f47e7c6f7f983835f0519"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
