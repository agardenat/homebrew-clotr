class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.107.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "b36019479ee3a7b21d91f57b5057d438b327436415a7c393d3ce08e6988a28de"
    sha256 cellar: :any_skip_relocation, ventura:       "9758b02cda4045dc87da834ecf0aea55c12d9ddbbf120226e6de7aa46c90e49f"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "625813260afd8c57d382c771f1cccdc3aee170ef481a063519d802d0e31c6194"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "134777764605364cc8a9cac912d874eaabb02ef637cd8c7571c1e056bbd9f428"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.107.0/clotr_0.107.0_darwin_arm64.tar.gz"
      sha256 "2ed153dc5e89f17850a44a8d52291970ffc1952d0792d5d02ef6876ed6163228"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.107.0/clotr_0.107.0_darwin_amd64.tar.gz"
      sha256 "290853356b4a06319b0a7b32474d32ec5fbaf946cdec58b32f884687f155edea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.107.0/clotr_0.107.0_linux_arm64.tar.gz"
      sha256 "b54ee89ad176607110060a48771fb91837b6327d71b518ed3681423d559ddcce"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.107.0/clotr_0.107.0_linux_amd64.tar.gz"
      sha256 "43fdc1259aa6cd5762f2c385e885ae5749d6728046f193121dfb5a18a711acc7"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
