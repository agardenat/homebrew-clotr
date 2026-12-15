class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.114.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "6ed735824071805a90080ce2af19bfc618f066651d2c4709755368b770a98422"
    sha256 cellar: :any_skip_relocation, ventura:       "b61c9d35190c1b4df449458393323c278d86a10ccdbd0101c2ce0443e2bd7be8"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "8b1e57bcbdbb21103df7b9d8f28168574232f49ab9e27536ddec6d879ed9d831"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "809f3a050943220ceea5b6781c6cc844e004ac5f03b0397393966914ba2effa5"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.1/clotr_0.114.1_darwin_arm64.tar.gz"
      sha256 "a85345b8838a78eec8b306d99d97992bef60793403100249ad4cdfc085726529"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.1/clotr_0.114.1_darwin_amd64.tar.gz"
      sha256 "0ba22adc23ef6c8ffe5d176b7195d9ce8e39960f6e98c35d9b58616014be3595"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.1/clotr_0.114.1_linux_arm64.tar.gz"
      sha256 "f4030e6818d46c8d97e935280579ec84ce3b4bbd64b6007df8ded3f81778c21b"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.1/clotr_0.114.1_linux_amd64.tar.gz"
      sha256 "f986435522e296e75656e432aff227b0dd4a3fe0308e140236db18eec6cf7f34"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
