class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.114.4"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "cdeb0abac0920659eebd178c2c5a44cd8725f39f7f79c19f8bb2bdd2932e96bd"
    sha256 cellar: :any_skip_relocation, ventura:       "f4557714f21f99736151b2ebf10470ef693fae9aac72c6ad543f859c63e54403"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a89d96023df1ba004e1612bfa0a798cf11afe8700587509e7bcef200475b7053"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "54ffae32e9cd2397dbac12b800588c05f0d42ea5e2158c8a1f0efdd34f3adfc0"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.4/clotr_0.114.4_darwin_arm64.tar.gz"
      sha256 "53514508cd2b1ea6f57395b4bb7e8e1c6df6e3c6ef45582084c32e0a944fa20f"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.4/clotr_0.114.4_darwin_amd64.tar.gz"
      sha256 "b795eefdce31917e61e33202191bd88c6f3356b7290bf8d4262f397e8b48b893"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.4/clotr_0.114.4_linux_arm64.tar.gz"
      sha256 "aa0f653be1eac44ae7aa8fd7122da02cdecf4719f1fa286b83ae856f0cc1381e"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.4/clotr_0.114.4_linux_amd64.tar.gz"
      sha256 "7812a4a89b513fd9a402cc83e833f49849ba35817c01ed7fa159566b3241dd80"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
