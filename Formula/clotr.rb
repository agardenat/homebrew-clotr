class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.94.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "acaa46439c0690bc2f10bee0bdb06f21da00443ce50d4ee67d8bd08f8df9d41d"
    sha256 cellar: :any_skip_relocation, ventura:       "ff0c59dc597830327953016f39efd2d5d72ddccf735cbd365fda85978e49495b"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "f70b8ac6fc63a4129f60a7ccddfcececfb6abf9e1ec5b55e816a900c69fd0f3c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ab37049805eb3a72808bcea1384495e2ae22e0efa51603b1a50d3ea6318d277a"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.94.1/clotr_0.94.1_darwin_arm64.tar.gz"
      sha256 "596c73cc531318f231dc8529a280eff39f1f4fa5851daabf9a39cfec2f14aa55"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.94.1/clotr_0.94.1_darwin_amd64.tar.gz"
      sha256 "37115aca1364df80ed3316d302d5cfec84ae60e16fb73acdf9d34a073cba2fe2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.94.1/clotr_0.94.1_linux_arm64.tar.gz"
      sha256 "e1360375fdec236b0f9c18a88d1ee82cf3c3247b9503c8843d15871e275c383c"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.94.1/clotr_0.94.1_linux_amd64.tar.gz"
      sha256 "d06baae9dfbc6baaf0e5eacad7fa2b76972e68a96eb22877a1adf1e04394c189"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
