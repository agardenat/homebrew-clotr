class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.110.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "205d44d74aa909e388789fca46665151235a74301102dacf5b3b8768314c0dd8"
    sha256 cellar: :any_skip_relocation, ventura:       "75e59fd4bc355b3c505b77b0d12036eedc1eb7be874d377072ce594b8c55f50e"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "7069d2bc92448697e6a6dbf93c8ecad212e2679f0d7d741bfc360c03745f7b46"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7309b231c570fff6fdeebfcdf968946f9f4aa87a5f7982dd2a81cd976cb4debe"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.0/clotr_0.110.0_darwin_arm64.tar.gz"
      sha256 "962ff4f6a359ec1aec788ef29cc6c8fbeb150e1b676014ad800fa0a8b6ae8328"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.0/clotr_0.110.0_darwin_amd64.tar.gz"
      sha256 "faea5ce231b8909116860477ad09e659aaba9e6794e6114072aab77790a1807e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.0/clotr_0.110.0_linux_arm64.tar.gz"
      sha256 "3eb89a752e7fe08467f793790eeb9dc9f7bfbce7f743e74885aba2d38b9e8a50"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.0/clotr_0.110.0_linux_amd64.tar.gz"
      sha256 "84ef487ce00229780af9bae17a767fb0402cdc1797009ef3e3ceeb254cb162c8"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
