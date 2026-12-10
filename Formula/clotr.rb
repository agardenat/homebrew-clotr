class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.109.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "6aed93b8f942f8c01cd129ae56b6564643563960fa39b93c9c6decf70cb7a7ec"
    sha256 cellar: :any_skip_relocation, ventura:       "fe9af9a8e906e6a0fceb96fb1bcc922e4a6e2d7121239e2f91799e3431743fe8"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "846d91932567f31ca66fd54e461d50b88deef23dee465005ea07eaf23e63b421"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "909ec3665fdbf6d36310c4a8958fba439c79bb60c792597eed86b6bf33213ae8"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.109.0/clotr_0.109.0_darwin_arm64.tar.gz"
      sha256 "c2d8c4993d7de64de59bfcfbfaecef8421da56c6e2d14556dd10db8c342e74af"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.109.0/clotr_0.109.0_darwin_amd64.tar.gz"
      sha256 "fd52da6753fbde4c775608f11a3d4c8c4415e1bb5afd8aeda2b8407f9c3eeea8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.109.0/clotr_0.109.0_linux_arm64.tar.gz"
      sha256 "123bbdcb737631bea02878287786c334e1f7ecc6147f2e9c43f18c24acca55ef"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.109.0/clotr_0.109.0_linux_amd64.tar.gz"
      sha256 "eafabd3a3c8ec047eb2015e4b0f0fe19c3a26cbce8df7f34812a4d534b92275f"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
