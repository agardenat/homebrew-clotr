class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.98.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "b7ac1534e0e9885cf88adc80b380dc333f6bd7f56f2584519d90d251d48504b7"
    sha256 cellar: :any_skip_relocation, ventura:       "7070cfb0373f8fcf071f334d06c36835418059a1f532fbe9fd756d862c745314"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "c39454bd4cfe36dbda5a2bb38ae925d979ed1f3f004225799f7a3c56bec3441f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cccc453252f6138e1dbc89fabd0f35acd20458506c1e5401610b4262c1512d2e"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.98.0/clotr_0.98.0_darwin_arm64.tar.gz"
      sha256 "0f68f94f69f743c5f113fb480258b514b19e4a9d0d7df52480bb717bebcdc0b6"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.98.0/clotr_0.98.0_darwin_amd64.tar.gz"
      sha256 "7b86c6ea9b9ad27627a92cd8f338630eb3db75df7acb435952866b2dba2ea799"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.98.0/clotr_0.98.0_linux_arm64.tar.gz"
      sha256 "ac9c00d32d55861ffd6ae5c0fbba97ee7488db651c8f4f00e0d5f0d49daad937"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.98.0/clotr_0.98.0_linux_amd64.tar.gz"
      sha256 "4edf75e5055a077b9913b7df430b6cfedaa05276ceb2a21fc91557458719d378"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
