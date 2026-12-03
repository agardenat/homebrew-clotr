class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.101.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "5d1d7c3f35a23f016305e7472754de77631d77272fa08427b30ad49abd31d6f7"
    sha256 cellar: :any_skip_relocation, ventura:       "b309067e194795ba7d0d8d43459de8de8b7e77bd7e026dbfde8b1ae369fdf955"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "68c75c4314f609b6022576a5d020044422354f4ae0ab6f848891c26059cf5bb1"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "58e3f67297dc32249848cb7f58835e7b4d4305bc16d5721503de046609ea22d4"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.101.0/clotr_0.101.0_darwin_arm64.tar.gz"
      sha256 "d2d2f5b27a430167b1a53b246fdaf64d21a93145c833ae1637d22a0f9ffdcd17"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.101.0/clotr_0.101.0_darwin_amd64.tar.gz"
      sha256 "c23d6821734e77dea75830a47730d5bba5f3fbebf7f87fae061c9a8b0e43b5da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.101.0/clotr_0.101.0_linux_arm64.tar.gz"
      sha256 "5b7078af4ecd0e89e50c649dc3e9f4023fdfbfaa4583e714b47dd57d963928c1"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.101.0/clotr_0.101.0_linux_amd64.tar.gz"
      sha256 "46c3b48d7ae953a24a9ccb1d030a1ba229f336c5ff8eca6204ea4ca8613f5670"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
