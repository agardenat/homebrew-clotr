class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.113.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "3f73b7ac1b6d483e09e2a4464843bd18d319a50429c485d8f5d4d3b620ed8644"
    sha256 cellar: :any_skip_relocation, ventura:       "1481a46d8ecfc00519494490e68b7da0d6c3644573630f210af3f2909488b5ff"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "9a92e2741c6f3efa4f6ca8cef9a5dcf3d7bc6f0b43490d500f5de38aa2241704"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0374062f17d9868ef4c0ba3b2ac03fe54ff0d195bb9b303d7446882742b9c489"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.113.0/clotr_0.113.0_darwin_arm64.tar.gz"
      sha256 "169ae31dbb266866215a225e267f37b3f54fa56be54e4acb54ca091e5dd34b7a"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.113.0/clotr_0.113.0_darwin_amd64.tar.gz"
      sha256 "8ca899ce36d23462d62054eeb2c1029954f3c6e598a98c3888e7d9fc0e236390"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.113.0/clotr_0.113.0_linux_arm64.tar.gz"
      sha256 "d69c511862b04eb9dfa90210d610ded8547e73b50104257deca343e63d6c9ab1"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.113.0/clotr_0.113.0_linux_amd64.tar.gz"
      sha256 "d3952f25a4cfa9f135f0b33426f4b9f21f33eecd02744958fbc86f832155f6e0"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
