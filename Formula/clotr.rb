class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.114.3"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "f1c8e6acef1b84eaeb8bd5eab4e2e90117356d961d45ba59488bc76deac2f661"
    sha256 cellar: :any_skip_relocation, ventura:       "6eaf161d63a3b8b19da2e5e44c3dc7f5f7c446c90810347ef20d3476bd64ea03"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "0cf8cbac759d8ce9b3b290c958d33ef18bde9195e4e7cd469f9b7f70fa1c5285"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "36af4b2959284ba80c0257d97fe85460d50e233206d642fe544dc411d90a0f33"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.3/clotr_0.114.3_darwin_arm64.tar.gz"
      sha256 "a193286d99070af37493125aaac4adb60bfa145f176cd3fa92d65b7bb3aa1500"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.3/clotr_0.114.3_darwin_amd64.tar.gz"
      sha256 "30c4075f74f45608a035db2b39f61aa187d4cda66350ec175104e142db443a90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.3/clotr_0.114.3_linux_arm64.tar.gz"
      sha256 "ce2833e28bd43813183574b03b43a665f761c9e0c2874cbbf8d5cbabb945eaf4"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.3/clotr_0.114.3_linux_amd64.tar.gz"
      sha256 "658f2ed8bbe039e1c6fc4422c72f18708eff4963e51d2a3944bae0793db4611a"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
