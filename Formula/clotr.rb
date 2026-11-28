class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.96.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "2015fb961aac5527a37ac88beb418fbc9c0422f690de3384f0dbd745db423321"
    sha256 cellar: :any_skip_relocation, ventura:       "364c77ec26f880feae132e6cd965b38b800069dfa10c5e139886926914b136df"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "75bf837d1ff17795ae83765a9544f29d1d49698b11d1b9108c6b346aeb47abb0"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5225ed09b21cf80fd8b62daad9c3c804cb7e87a9930a30a035bce7a1658d498b"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.96.0/clotr_0.96.0_darwin_arm64.tar.gz"
      sha256 "d7f5a80aba3a78907ac9bfc68ca2f1fe298362bf1b87b1e1ac3e97efc2d6db76"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.96.0/clotr_0.96.0_darwin_amd64.tar.gz"
      sha256 "16ac051fa2bbe11f422d50b1435e131ad15e5712ddca5e6e915eff74dc84cfe3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.96.0/clotr_0.96.0_linux_arm64.tar.gz"
      sha256 "77c237c5e3398e8b96133c4eb8e6ce0b308b011292d6ecc897866cf09f21610e"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.96.0/clotr_0.96.0_linux_amd64.tar.gz"
      sha256 "d69fa8de589b05a45ddedd085277e6610b3392d433088d4f475553e73ccfa3c6"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
