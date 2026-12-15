class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.114.7"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "e136b80579fd4aafb1739f3cd9b8ba7e21b8d45b414004cbf20bae68a3b9d508"
    sha256 cellar: :any_skip_relocation, ventura:       "088d9a372aa7e3fcd04d042e6fe3a9a5a64a3fe987a72323cfa5bb881d94608d"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "b178c6e0595f720c953efda107585123bd12b8c768f1585332926c507b680864"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9cd40c472d67c6982e24fb0023bcde333bad77fe3d0ed5fc3bbeaac975f7fc85"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.7/clotr_0.114.7_darwin_arm64.tar.gz"
      sha256 "53bf0d56bfd6d5b351507d10637d1fe4b1085745cf12c7d86e530101b64689f2"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.7/clotr_0.114.7_darwin_amd64.tar.gz"
      sha256 "9de6464fba12a68a74f23f109c28e25dbb60c74a66b045d56bc1f2a39157845e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.7/clotr_0.114.7_linux_arm64.tar.gz"
      sha256 "409b0fd00f372c5ad13931768c7301b32cd631f6979f685b34aa8bbc7b938991"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.7/clotr_0.114.7_linux_amd64.tar.gz"
      sha256 "b3e44200d242df10f43cfa9e1f7901fbcb0e0c009b429fdb4266d4fce3a64d0d"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
