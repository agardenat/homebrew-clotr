class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.117.3"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "7de2b5a62b497b0d7073dadac3afe4123e76cd2a7e0160b97c3603aca36e77ee"
    sha256 cellar: :any_skip_relocation, ventura:       "071616386617afa7722aad98a60c4f2dff335aa472055c85a5dd69e07a703107"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "b7bf93f942a87ae2783000813a7ba941fbb924b383e52db4065d0210002d848d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8b9bba0f4ee5a793d7d3939be51a003d7f13dd8fa34931bd13b73904a25d2a6a"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.3/clotr_0.117.3_darwin_arm64.tar.gz"
      sha256 "c9d120c804be6f1856c7498e330ad64d2d43f469596803bc9986d946e56d3ba2"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.3/clotr_0.117.3_darwin_amd64.tar.gz"
      sha256 "1ca2b59fbea2c639c5cdda4dde68c936ec758b563eead78cb903719b1ea33584"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.3/clotr_0.117.3_linux_arm64.tar.gz"
      sha256 "686624e5f4774805c3d69e6b19335fa06177ac4614ce915893f040da1280a873"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.3/clotr_0.117.3_linux_amd64.tar.gz"
      sha256 "38994b1d0bfc29fd91bf0c779a5153793b75f1668cac3dfc238fe6aa14264b8e"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
