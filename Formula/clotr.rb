class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.95.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "dc7012f228ec0a4987b2b43e052ca5ccfe5c877c2388c338974a02b5344757e0"
    sha256 cellar: :any_skip_relocation, ventura:       "b06cd811a85145b2a1a0ada2ca88e68f3daebd4b462e07330eace123d0bad276"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "7a6a200470f72b6ae869c5b4ce7efa1f96d4ef3f8a26b652375c3e9ca9552952"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c2f4b07c3c445e8072e1c3d5228a835db6345ffd1ba8260f47802bc42eb95adc"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.95.0/clotr_0.95.0_darwin_arm64.tar.gz"
      sha256 "f1fba3024b55dc020d869dd89798bfa0f81fb1fd686c1b70a162631174cbec94"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.95.0/clotr_0.95.0_darwin_amd64.tar.gz"
      sha256 "c4c47838e3b9a8201bee2cee97aea51cadde9fe64668fc1ca6adf6812a9bb663"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.95.0/clotr_0.95.0_linux_arm64.tar.gz"
      sha256 "11dc77d8f019b4ac53efaaa36a94fc455a36142411a56b29e039f5b4636fbf09"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.95.0/clotr_0.95.0_linux_amd64.tar.gz"
      sha256 "265d60fb82c4b5103b29215503c24a589f6b1970dd42432f66dfd07ff2ad1af3"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
