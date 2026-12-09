class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.104.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "be9465a9f77fd69dfec4d09cf03e02933d380130b0341d350483e2e4aef6f54a"
    sha256 cellar: :any_skip_relocation, ventura:       "b8748b751dd7e862f096a76c6f81443477bbcf2a01cf7786df53cbccd55c5557"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1f964005f00c1afc53597822ff3e032a07b5aab2252aa4021edd3801748c7313"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f05d7ce1b82e7ff91cfd272f32bdda5140bfc186b7842fc3e16340490d49790b"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.104.0/clotr_0.104.0_darwin_arm64.tar.gz"
      sha256 "2831337eb580279f6dc95c475dc701e908e2e6d79deff6c97d366b24015ff9b9"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.104.0/clotr_0.104.0_darwin_amd64.tar.gz"
      sha256 "08bc41f4102149e817a20ee35342ffc3ea639cc2e16748c793d50e999ae9785d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.104.0/clotr_0.104.0_linux_arm64.tar.gz"
      sha256 "2fe15c06c1ba042e3cd165ebeb10a709d3c0ecd9f7f0dc05b6abcfecf899bb94"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.104.0/clotr_0.104.0_linux_amd64.tar.gz"
      sha256 "813d465280a2294989d7ef098455b2949b5d17fa04b21967d7a43a49a2d9b762"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
