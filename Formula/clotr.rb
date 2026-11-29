class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.97.4"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "92fa8c048b15383d02350b819faa1cb5804130e7725085a028e1f9ab7f79ae13"
    sha256 cellar: :any_skip_relocation, ventura:       "64d9a19bd83df986fa06de97617591e73a1f62b68d52bad765486967ccbc7724"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "442a811f4852cf1636c4125739daa322092a671fc4a3f8e0057f1d679c5b955b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "65c6a87478f7b0660aa38d410e5766d47788c28d4784646c4121006c104dd495"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.4/clotr_0.97.4_darwin_arm64.tar.gz"
      sha256 "abaf1f8530d6cbbd62010a3116372025eb244e1a95fe0e019c4b00be7bfa26e0"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.4/clotr_0.97.4_darwin_amd64.tar.gz"
      sha256 "da73ab921791e19905e8de6afc1abbc80d0f580e7e94fcc233af71371d760794"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.4/clotr_0.97.4_linux_arm64.tar.gz"
      sha256 "c8c452e23fcb5d93628529d460e190e40019fe0711d0388d88be4103ffd61f24"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.4/clotr_0.97.4_linux_amd64.tar.gz"
      sha256 "22e9a0057a7855fbbf524efa27f64fee8a430f2f2773ab370bdf272fa73729bb"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
