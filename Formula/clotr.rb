class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.118.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "674b62fb8c369a637f3e3047041b0d55cad9724db198c9be83c338366bfb5100"
    sha256 cellar: :any_skip_relocation, ventura:       "58974cadbf353991e0fd7e4df14e49256debcd904c78e9e442c3c42c494a5b16"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "25258a48b4eaacf5fee49b6657075e44f19e868d6927592ce21b0d63f6d058ef"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "640808bdb7d645e8f10319befd981ca433d4cec528f9a1b3af61e19dc656ca40"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.0/clotr_0.118.0_darwin_arm64.tar.gz"
      sha256 "87a62a0c22e89e9bffc894dc20f83e0d9d6e8d9a9d791278c5db0b9995c5cf4e"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.0/clotr_0.118.0_darwin_amd64.tar.gz"
      sha256 "b3a67641f7df2f347c6cb3320f50d6ff30088b6bfb159aef2191bacbd708d653"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.0/clotr_0.118.0_linux_arm64.tar.gz"
      sha256 "8ab90a2d7382aae428ef81ad91ee887dd2c2ab39d6ec48e5676af9bd6140fe07"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.118.0/clotr_0.118.0_linux_amd64.tar.gz"
      sha256 "809c23986e719fa901b26e4b872ae375aadd22693d5ea1e0d62bf322992b87dd"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
