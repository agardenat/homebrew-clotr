class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.112.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "906905b6315e9f8a1ac4d375151f8c6b0ff2a8b8dc0c996309591aaaf448c978"
    sha256 cellar: :any_skip_relocation, ventura:       "e6c8e4f4a783db0eaf3cc577017966f27bd6be8291ce6b9444c578e1dc91213d"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "ff5a3471140589b49a975eda80a20328653bdad064a5e7d9614535028b1b72fe"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "19ea0acfe8daed1091497c5757581bca7de5578d787f9593deb1e6eeeec3fe47"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.112.0/clotr_0.112.0_darwin_arm64.tar.gz"
      sha256 "e05edfc34c135318e586ce953950ba363313ebfdc626dd5af4a30c26698f37ab"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.112.0/clotr_0.112.0_darwin_amd64.tar.gz"
      sha256 "cfaf79cb9bcbc1b04c8e5749221fe4b2355288dea114764d9d2f567ce2dfb5f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.112.0/clotr_0.112.0_linux_arm64.tar.gz"
      sha256 "e690271d062c49f036f6b64bc75ad00001aef7a0dccf6b8a2449fcf106bac615"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.112.0/clotr_0.112.0_linux_amd64.tar.gz"
      sha256 "8b01c7dac20c4c61bcabf1b3dbaa91fc9b33c439649b05d11acda51806ef83b3"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
