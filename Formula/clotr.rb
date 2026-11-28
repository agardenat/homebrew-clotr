class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.97.3"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "a56af1acc314aa433291d0ac949e1ca8994ecd3cef369c359edb03de3aaddbff"
    sha256 cellar: :any_skip_relocation, ventura:       "404a78c05efce35ad5a54b6022f788300942d00ff81a631a3cca140623b80659"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "5e6d5cbcb1166964d2fcada1c57d93ccb9dd07581e2d16b091944deff36a6734"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "26f1fe37180bef9d6a339f96713d7799e546cdac632dc77914d09e5c0837b881"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.3/clotr_0.97.3_darwin_arm64.tar.gz"
      sha256 "496dc4b67d2c572fec726c98f648bea6bc8cb7e8f957f21d57d9814f3e9e9a1f"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.3/clotr_0.97.3_darwin_amd64.tar.gz"
      sha256 "b588af308e12253a33ad60c4eee38b66cad1951f1d25c4d459f6588fd73ba280"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.3/clotr_0.97.3_linux_arm64.tar.gz"
      sha256 "754099e361f57322a005096654bc0856cc1fbea7db185422652bd90fb7cd0869"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.97.3/clotr_0.97.3_linux_amd64.tar.gz"
      sha256 "187f71c43674ca07d8d5e8eac40edbcd2aab5aced37deff1b82037606e1149c5"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
