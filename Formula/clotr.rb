class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.103.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "d557aa6a45304ffaaec7325ee266fc106c7976bed6a1c16e22c03a070942c7fa"
    sha256 cellar: :any_skip_relocation, ventura:       "f077500d7fef8e6e84601dad534e860e7099cc3cad17ea3ca760cd7f41868997"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "4029527e33e08b00b2979f9e4e4e37a76bf464255d72e47681159d0c18bf72c8"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cb52729864cc0ae807036a0a3e4d51270d87696221c50be04150c6a0514cd14f"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.103.0/clotr_0.103.0_darwin_arm64.tar.gz"
      sha256 "9450b41fdde34ed4ecc60face8a4d69403675268a71bc0b86ef5fdbe14231bf7"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.103.0/clotr_0.103.0_darwin_amd64.tar.gz"
      sha256 "cff52eec85d423fd6888c4c10e7500316abbbea155213e6efc07bf8fdcf533f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.103.0/clotr_0.103.0_linux_arm64.tar.gz"
      sha256 "2199c67b8ee1f3992617ade2937c67abe9a1ac3453741dd33316b3a2249b75c1"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.103.0/clotr_0.103.0_linux_amd64.tar.gz"
      sha256 "2ef2698c26c1824054eee1af7985b88fe740f78ad70b017e6ea879c046e4afb8"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
