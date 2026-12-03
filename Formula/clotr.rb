class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.100.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "aab4bfa44574946c9d7e7a9e3588007e7e75b161428b538f8b93b21d1ced8bf8"
    sha256 cellar: :any_skip_relocation, ventura:       "d2be2282fe9d8e1b61499021bf0ba38c197a5553417011b60f8f087e33ba88e4"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "ca0499f154c33b51b90de9a7c0e64cb8200c7282a7bf328b460f4d7468bd1e66"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "19d42290a4528cf48b9d0cbae2245dc4258bf7bddef8f214af9e029619c213f4"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.100.0/clotr_0.100.0_darwin_arm64.tar.gz"
      sha256 "7150a7b2eab790c7ec5b51e4b4bdced3d9cf19b17c5f82a1222fd5f2ca7906b9"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.100.0/clotr_0.100.0_darwin_amd64.tar.gz"
      sha256 "9527f01817bc687870d9fa31e78f701f1f7ec2545868c1f885194bc668405cfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.100.0/clotr_0.100.0_linux_arm64.tar.gz"
      sha256 "ec6f0da5d9e99869c9e0300475aae9785a80679a61f057c8826941294f8e6625"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.100.0/clotr_0.100.0_linux_amd64.tar.gz"
      sha256 "a08357ca4da90624be545ee314e021ddb04a5b2e992e6a66b9835e18e22bd6c6"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
