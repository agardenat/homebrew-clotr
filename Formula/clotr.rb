class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.97.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "b8ad1ba73dff516ce0e8fe978924d4b34f6fca0118f264c0b9fda69589cdfa30"
    sha256 cellar: :any_skip_relocation, ventura:       "e4af87dfc1c23fcc7b04041b82365d5109289c18e91261b5e995cd85f297b914"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "3d8feca9711ac04d6e017c913c2952b3bc60bba6e2173df99b7e20a7634fb550"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9837f8d5e9f1eabe85f7a7c73cc5d2b73008e8781fcf3752211a8a0c91a63cf9"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.1/clotr_0.97.1_darwin_arm64.tar.gz"
      sha256 "5696e2b97967f40f71cc15d06e95465386e472fcee43312dc97c34125570c8fb"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.1/clotr_0.97.1_darwin_amd64.tar.gz"
      sha256 "a7e6686a0f24a00f39666dd214bcc4cce81450833c18f30a026935a2aabf6a32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.1/clotr_0.97.1_linux_arm64.tar.gz"
      sha256 "85e0f3ab358e6610d692d14dab0a02cc2727063428a262b9bd754bc5ae484708"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.1/clotr_0.97.1_linux_amd64.tar.gz"
      sha256 "c543c22cc7c62f436fc067662480fb76066962b7aa2657a264938f22cd853472"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
