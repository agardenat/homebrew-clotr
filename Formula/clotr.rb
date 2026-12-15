class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.115.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "5d6bb4d0bb0e45d5d156c32568fde6e13393e00e7e0cdbbe7037fa0868677501"
    sha256 cellar: :any_skip_relocation, ventura:       "7bf02a0cb3335e200e06736bfcdc34e1ea18e57ab59a744bace5f02b667f0a51"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a328e42fb79fc68063daa6d3d5e361b70a1b3a25095ee3255577a822f73b4dd2"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "727bcb0c1f710acf8196142252b50dc04f25a44beaee485f07d9643abba15071"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.0/clotr_0.115.0_darwin_arm64.tar.gz"
      sha256 "50bdec27f5913bb7c159aa821b182bfb351db15331db2db00a455bf1bc4f92bd"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.0/clotr_0.115.0_darwin_amd64.tar.gz"
      sha256 "75fda774abd93199c769e7ca41c18f429fc2aaf7ad35bf08a6806013be8af28a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.0/clotr_0.115.0_linux_arm64.tar.gz"
      sha256 "d2e497849dc92acf3d0e7638e3581143795988f7d57c1c948e278a1b04816753"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.115.0/clotr_0.115.0_linux_amd64.tar.gz"
      sha256 "6fe8489fc3896a37009e49080dd98cf591aaefc793de63dc808be06aad66a0aa"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
