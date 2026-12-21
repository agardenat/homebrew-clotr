class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.117.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "991042b8b8d0ce779057e9894143a032032c4122824a071950b810011591aeae"
    sha256 cellar: :any_skip_relocation, ventura:       "0fab0fb027ce8d6f3775d725d9608b8ddc0c77aeca574d003e075e7f8d64514a"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "5281128920ca2a27acf387b00bd33f1217d5f6b63786100c408ee202172dd21f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "520e1ced961d8bee2aff7cf80779f4026ad456d62ad4dd8e7aa959d7e6a8881d"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.1/clotr_0.117.1_darwin_arm64.tar.gz"
      sha256 "c08dbe6137bf9bfb6a86bd4c9d50f5d2dbd956a765b86f8e187024d2ddb500db"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.1/clotr_0.117.1_darwin_amd64.tar.gz"
      sha256 "4baedb374c6d1539ee313f0b2041d967f58136a38749b007790b73b985e2222c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.1/clotr_0.117.1_linux_arm64.tar.gz"
      sha256 "ec31d68e1d8212c3e62232b77087448c9688f8a88b8dab352c6aabebc816b5b4"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.1/clotr_0.117.1_linux_amd64.tar.gz"
      sha256 "bd2afa39ba3cffb04e81903bdfddf2a6a14dcaa413348a0e3b59622c8bf2206d"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
