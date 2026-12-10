class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.110.2"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "53b0ac389144dc342adf34a2df49c3211ab5ca29c0fb00f3df4333f78b221bad"
    sha256 cellar: :any_skip_relocation, ventura:       "e595e83c66a84fdca77a074f6c5150708a112e1c47cdb70e4f09ab89b01b4359"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "d8193647325b0cc33b426c3036e9fea17320d8152454d66458f32a58e9b1bb94"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f145cdc2e34d7780d9e9a85935afac0d73061539a6805026c8dc9d1c9bc817ef"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.2/clotr_0.110.2_darwin_arm64.tar.gz"
      sha256 "530ef1b643c46057dd42557b0f1be8896c125e709a4d7230b60427e30baa9951"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.2/clotr_0.110.2_darwin_amd64.tar.gz"
      sha256 "68fa766f442fe8b5deaccf3585e35fc8d2adc030c710d70b86dd3fa54af83601"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.2/clotr_0.110.2_linux_arm64.tar.gz"
      sha256 "90484a4f71dc80eb61028b89eb6a2a8327bc14c73de42b082606099830a39d63"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.110.2/clotr_0.110.2_linux_amd64.tar.gz"
      sha256 "6f08fede7e8daee5dd3d031685a2bf9a71d8589f1cc10c95e1663cd50ec51a56"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
