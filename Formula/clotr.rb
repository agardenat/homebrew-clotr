class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.118.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "36421fbece8ddedb0d3f4a7b71d27fedbc0f2c09d0be4f8c954a367e85a82295"
    sha256 cellar: :any_skip_relocation, ventura:       "5cdacec9d2c4cf92b74e03f2bd11c49a4504e5526b081bd6d980d7c8accdc010"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "ee574f5c789596e825bd4c517f3640160101cd6b8c05a1762880a534e26d7024"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5f1c7a7e2c7b8770a3674c17d88a3dc4af2688ca3d43d0c84c621cf4df9519c8"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.1/clotr_0.118.1_darwin_arm64.tar.gz"
      sha256 "eb86f6d66c1e186ae7777dd85bd78ea0afdf8956187d309a0219ac9b03ab0ee0"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.1/clotr_0.118.1_darwin_amd64.tar.gz"
      sha256 "a2ad4015430c3f1260ca1d58ac327a3cd2b138156d16fe35358d2901dbb3d934"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.1/clotr_0.118.1_linux_arm64.tar.gz"
      sha256 "c5dfd55422b326b1cc91e7c5c05d50cc6699801450bce7e4ebcb81e7f2067393"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.1/clotr_0.118.1_linux_amd64.tar.gz"
      sha256 "e39e56bdad1728cfc80e2d1f0fe14c2bb1a285e508ac21e92ddca5d29cb8e6df"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
