class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.111.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "05c00d2021691a8a68740cac049268eeac50a7178a678135f86cd663674fd479"
    sha256 cellar: :any_skip_relocation, ventura:       "da39aba24774b3b44cf9d9662ba89652975551201a8dd72e054d56808164afc1"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "2a9f2d36daa91e0f9a87d5e847503e92832a57d39defd961cc7d8c2be8dc2699"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6c07429866f9751f5bc0c8c16579cc08fd96502a072905c3f0cf4877b27c821f"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.111.0/clotr_0.111.0_darwin_arm64.tar.gz"
      sha256 "7e93fb8f6e1e1d2bae9d9ed0aa4a781ba5ec61d687ea89a6f6bbbf6938a418ed"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.111.0/clotr_0.111.0_darwin_amd64.tar.gz"
      sha256 "6ad7a4f226a2c35f7de143fbd0854c6654a37a275e616036a1ddb6713a81d27a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.111.0/clotr_0.111.0_linux_arm64.tar.gz"
      sha256 "b36584b174e8ba7aac9fe96b0611c7a9e27eb4631328c1bce82570fd33fdc313"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.111.0/clotr_0.111.0_linux_amd64.tar.gz"
      sha256 "503b26fb4678d0ad6b58b48ce48e567b9019c44f5748239bb0180caa5de5b950"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
