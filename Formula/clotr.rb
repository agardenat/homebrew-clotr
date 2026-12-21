class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.117.2"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "de954a352ff2f633ac3d0f108c6018f37c97f9e06e8624fd5b1d9dadf2be6ecf"
    sha256 cellar: :any_skip_relocation, ventura:       "b7bbbd0316952124c40ce23ebe11f541414f9086cd3d4feb46f4864c0077208c"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "99fcba70159da6509225f9d84ac6bf0c6985611e6779cc3591c8e07eb5080696"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d0955de95c057e0965805c366a5c513c47e908c7ccb2620977349439963041f1"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.2/clotr_0.117.2_darwin_arm64.tar.gz"
      sha256 "655c66af6d36baf2aaea3fa8587be88d8099763a5223eb1b98bc32d1d296fc65"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.2/clotr_0.117.2_darwin_amd64.tar.gz"
      sha256 "981ad940bc7ae329a1214b2f60a17bc4bde33016050ccd4175b17585e24dfc9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.2/clotr_0.117.2_linux_arm64.tar.gz"
      sha256 "4d84607958b41ac5d0e04c83f1214c0d590fef4ac3247c58aa9ea3f8d1c9be4a"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.2/clotr_0.117.2_linux_amd64.tar.gz"
      sha256 "a7c53b65f4b6ed50cdba8898c319db249740af9e3eceb667d4795a7b20f61503"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
