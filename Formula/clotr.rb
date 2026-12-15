class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.114.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "df6014659b0f6c0f7722001413a0f71c136f3badf93ea8f9a5adffd616440bbf"
    sha256 cellar: :any_skip_relocation, ventura:       "eca7d6d282cbc4e60d10d158a54c14365e333f00e6968ed14ac4610ddf499b8b"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "54940d0d9b5560d1fa8120455f3606fb34c4263a611e208ef2a182e29ec6539a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "cbeead2525ddd07dc1423d61497d9d22ff3eae6f6d3816709ae7f12f63e6915c"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.0/clotr_0.114.0_darwin_arm64.tar.gz"
      sha256 "e05dd73d48682238a43197adceb34b851dad7ad61e2ec0445bc85d2444b53e69"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.0/clotr_0.114.0_darwin_amd64.tar.gz"
      sha256 "6f6c3b9b3dc2272e7af93e5c56e9fb49943d8b660f10a78ebfca67ab5e9113a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.0/clotr_0.114.0_linux_arm64.tar.gz"
      sha256 "d74f339a917ef787c30caec417b76f96f7d71abd73d5224b2ab85d6cb0e891d9"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.0/clotr_0.114.0_linux_amd64.tar.gz"
      sha256 "b71f4035512dfcac104e21e4c76cd85ec767682715432f380a1ca677e1e4f96a"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
