class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.106.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "e23c3a84015bf2f3f6b90b86d7753dc89c328d143f02e500d3d96ddaeb8a5f70"
    sha256 cellar: :any_skip_relocation, ventura:       "e90ef7feb911826971fb7bb4ef5a01ba152620f338ae798fab3e8997f3239b07"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "3ee022c074e420117d9d721c260ca92854a8ad45db73b42a80758bf58f94ab38"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a600cf939c8392b80f60f93eeba20dc0ff708d54e9d0bf8bf9899e0812c4f638"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.106.0/clotr_0.106.0_darwin_arm64.tar.gz"
      sha256 "970386258a92941b59b6361a259b5be269ea94f4e2d89f8e837e6980912aec2e"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.106.0/clotr_0.106.0_darwin_amd64.tar.gz"
      sha256 "676e294646dcdc9696cda1934b531caa7ef6d3bc6cb41008820eff57d69ae91b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.106.0/clotr_0.106.0_linux_arm64.tar.gz"
      sha256 "d78c7581fbe63a98cd93de167683748ff1557c31b183a4fb10cae43d96ee4fe2"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.106.0/clotr_0.106.0_linux_amd64.tar.gz"
      sha256 "0fe79d9d639a321816dd06c54085608a4c5a1b9c1bde6c717e785aef53216738"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
