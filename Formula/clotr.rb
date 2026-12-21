class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.117.4"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "509e6479f8e1af9859ac39505a602901ca3387af715f0966ace35e81d1aa4f5b"
    sha256 cellar: :any_skip_relocation, ventura:       "bee3241cd57c72db43fc4435204165542d12efded630923c531914b3a8bc5a41"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a3a3d9b68d0a4e9b69fb5d69d1973c37ae0b30afbcf690dbc2dfc47abf4ee40c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "43ca732df4c6884a586eb080bdafb8ace1668b3866f58edb1f0b956c0b5e5cc3"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.4/clotr_0.117.4_darwin_arm64.tar.gz"
      sha256 "c2852f5d94888354cdcd3bb4448e09544bca8c95300f2904a0db9b01f7a8d5ab"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.4/clotr_0.117.4_darwin_amd64.tar.gz"
      sha256 "f75bf4d3ce0010e2a178df290598b65320c178f2baf44afa463015ac6e4c72fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.4/clotr_0.117.4_linux_arm64.tar.gz"
      sha256 "740ef6a04fa4c2e00f10e72f5694ce864d4e35397361f0709119c7357447bbb8"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.4/clotr_0.117.4_linux_amd64.tar.gz"
      sha256 "27fb57927b77d15180db943b461b63335a4982379738675810a9b590a345e7a4"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
