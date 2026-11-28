class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.97.2"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "c2e5c14b727f347d6155f58e638136eefb8fa71619d9c76fafe0c8940dd0cabf"
    sha256 cellar: :any_skip_relocation, ventura:       "cc5de3d271cce4387d4de0320a39992a4383df5cdfe94b99b52844695bca546a"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "86c4309c8eb9801fe9f767b8e9172e76abb874df0b9b0457612c27b673454e49"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4afa1753cef965e13d63e9895d280376dc23cd345a3de5a8200619c6a446101a"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.2/clotr_0.97.2_darwin_arm64.tar.gz"
      sha256 "f8b8cbc9e77c8d6b86b6b45ea4fffd8a473f2d77d73e7ecb68696f9000409b15"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.2/clotr_0.97.2_darwin_amd64.tar.gz"
      sha256 "8bb72015d4b5a712c5cf3822020da049caa187e5c60525373402379028fad289"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.2/clotr_0.97.2_linux_arm64.tar.gz"
      sha256 "525c1877717098860bd2c786f89a778ea7d6a700e55d464c62c825dc3ccd9352"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.2/clotr_0.97.2_linux_amd64.tar.gz"
      sha256 "e3b186699a83476e83f9634341a88e31db31b3cf8c677155bc071c711a88000c"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
