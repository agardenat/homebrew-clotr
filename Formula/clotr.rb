class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.118.2"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "b3375df931a0893103eee5e6c359ec4a2cc06a45ac0ae117e627a28d9d5932d9"
    sha256 cellar: :any_skip_relocation, ventura:       "cae9e8f89d55d96b7c442abeba4c1659a087a9a1ab86ac61fa0a8a118b25457d"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "b5b8fca5ebed651600687c887bddc0695389c500f6ce8f7cb767a2012850b787"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6736b1ee30c19fd152b1d99b3b028f3928efe799f15b308c680ed391d9dcebf6"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.2/clotr_0.118.2_darwin_arm64.tar.gz"
      sha256 "29c5ff60dc29e29bd417212b954111af6620d8e34b96638a9649baa62569b655"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.2/clotr_0.118.2_darwin_amd64.tar.gz"
      sha256 "4062c04d1747b3cd8e4b3e85f39765d9f973cd92173de181fe2d3b04a38159e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.2/clotr_0.118.2_linux_arm64.tar.gz"
      sha256 "e2280bac5c0fce29a9c56475997b3370fc5d8c4127c4014d4a5eead539edb97e"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.2/clotr_0.118.2_linux_amd64.tar.gz"
      sha256 "854feff7ad3bbe06a3cd2d324596b18db18eb82bc2324f8da90f72fab6479fba"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
