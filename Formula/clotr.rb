class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.116.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "6ea04c912189999a61849b2ab601973b0b8c4c60d9b2b4fa56e5e6ade7d3c602"
    sha256 cellar: :any_skip_relocation, ventura:       "2b47473299b43189a03fdb08f755ed72696f9a0ed7b17533c7983cd302350ca6"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "91c32e5a7f5dcb2506a229a156cf85f4e26dd3cff36142ad46165b8f2701e7d1"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a94e0a441eb68865b8b2ccbd112fc89cf19edbe5f1f99dc6cca5e9bc970a8f4a"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.116.1/clotr_0.116.1_darwin_arm64.tar.gz"
      sha256 "f0ed2727b04d01fab881bcebf07f50caabf2a726b0fef7a9fa24323c68e416f0"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.116.1/clotr_0.116.1_darwin_amd64.tar.gz"
      sha256 "59bc4f8560c01ba4b4767fdc1669063211479340886a391f2f7443f19c5913e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.116.1/clotr_0.116.1_linux_arm64.tar.gz"
      sha256 "7ff97969ef85030ad0edd37f44263440b7eab4545f6e75785108beb5950d29b0"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.116.1/clotr_0.116.1_linux_amd64.tar.gz"
      sha256 "a857646c26c107310d2894bcf94f8d7d466a9e1165da98840b4875df37e5cf8a"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
