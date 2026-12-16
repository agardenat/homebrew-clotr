class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.115.2"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "625f996888af73905bc07b904c3214c81971fd0a836a1cc09c6541b0bb6a8420"
    sha256 cellar: :any_skip_relocation, ventura:       "7c4d63382b29525d9eb68cc86f6dd45757fe5ea33df3e2d4990ad9cf9cced18b"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1ebc74d354d37483faa347fa6a95c5fb0a0a498b234262525ec782dd415c964a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "70149275955124b5f71feeb2c764aed700887e8c7ab60d9981a225910df5824e"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.2/clotr_0.115.2_darwin_arm64.tar.gz"
      sha256 "84f01824bc54aa31de80c69b8df66078098065ebfef6f4945eb8591ed883c146"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.2/clotr_0.115.2_darwin_amd64.tar.gz"
      sha256 "6054c83a7fa29dabc1aa6e70e795c584fce238e0f7e911fee46a158a31176ef6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.2/clotr_0.115.2_linux_arm64.tar.gz"
      sha256 "e18e674b7f8ec345a25f6ed1e90b5762b8cde3f89158b7f0b86ac0879361fa46"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.2/clotr_0.115.2_linux_amd64.tar.gz"
      sha256 "a1fc241653661bea9e954d9c85c8e5877a5b64a51a12f064757afe42db21149c"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
