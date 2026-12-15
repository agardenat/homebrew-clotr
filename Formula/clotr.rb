class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.114.2"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "6cecea907174093fd7f1198d308d522434b4041abd4ed2d27dc95acd9056a0b0"
    sha256 cellar: :any_skip_relocation, ventura:       "701f828f6997089b56fda1974fba385d5d9cb551e4e1541d14f4e07d745e3c72"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1adde82570f55aaa97518d9d482089e54de2c8675c68ae48f702d7b1707dc1e8"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c296cf85e8c9f40d9b69efb23ef5b59ab9db736485ecdd6f532a256787104caa"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.2/clotr_0.114.2_darwin_arm64.tar.gz"
      sha256 "5799066d39a754dc3e7f5472d9a3f5f5e5f06b01761ca576020951f53d13ecad"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.2/clotr_0.114.2_darwin_amd64.tar.gz"
      sha256 "ac0016f4ea91142a0dfed35f73b0b7c461ba065b278a788f01b70aa093f8480d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.2/clotr_0.114.2_linux_arm64.tar.gz"
      sha256 "ba339e3acad9c2fd04c4070bc46cf74ed946981e3232b6a91c27b0d488688681"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.2/clotr_0.114.2_linux_amd64.tar.gz"
      sha256 "fed1a1d0750190c7ab6e515130c65f479dcb9f6a19cce336582dde70ade0d726"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
