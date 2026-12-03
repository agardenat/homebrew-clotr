class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.99.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "ca4bedc54946366e001cad7eb04ab9253171c3e7ea271c58e2edbad1f681eb47"
    sha256 cellar: :any_skip_relocation, ventura:       "d846ced105e95266c173c2d9998a4ce44a64c99517764eb2edc1dfc8bb434427"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "78abe1079fb51ee64aaf48620dc0f1e18f4e6b3bd98c9e912c5962366942d267"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "61c4fdd734e71adca120f72bf45e73e40f674acf2e8ea594d83e2d244cf8a7e5"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.99.0/clotr_0.99.0_darwin_arm64.tar.gz"
      sha256 "bc2b7d743a4d5dd9d78b782733fd41516c59c4559989a118d87039b4cac3a79b"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.99.0/clotr_0.99.0_darwin_amd64.tar.gz"
      sha256 "f18ae28349776a49fed73d21a7182cf8773e083ff73e030caff617cf9aa46665"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.99.0/clotr_0.99.0_linux_arm64.tar.gz"
      sha256 "cbc369bbdbf4062a646d3f763f8b9ea58df13015fb031827b14ea7451940b653"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.99.0/clotr_0.99.0_linux_amd64.tar.gz"
      sha256 "df44e927e635a943efa73b9d5f4466a4833702c6638b3013bed179df831f4051"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
