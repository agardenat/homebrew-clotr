class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.114.5"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "6a882c5e574c308095197e4a3bed9d1718c4c2abf0f05e28be17d3735b3b51f3"
    sha256 cellar: :any_skip_relocation, ventura:       "c810a9cdf9053d1ede2ed8c0beed566e2c03f69735f23938fe010b53dacbfb2f"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "0537cbdc171e4e575643b2014048100dd375d704e9dd33ba35fbd63554f5756b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ac6ff6d694066aef90bc5f5319603995125baee0f73db8a6be7aea0801abefe6"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.5/clotr_0.114.5_darwin_arm64.tar.gz"
      sha256 "647aedcc5b6ecf6ae6e71487ad424e772653b4cd4d5bf7cb7d2ceafa3db17187"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.5/clotr_0.114.5_darwin_amd64.tar.gz"
      sha256 "6fa3fc227661204f3a2a1072e73da3dcfab1b7ac1d4a4f219187cb02da865438"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.5/clotr_0.114.5_linux_arm64.tar.gz"
      sha256 "be84a991ef6429466f938da7d31486e04553770ed85ec76f0c0b97a664da6ed2"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.5/clotr_0.114.5_linux_amd64.tar.gz"
      sha256 "3fd5c71529b3382eb913b7bc492d4d7918478dc392477bf60813a9c40f38396b"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
