class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.108.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "9875e1f8a7a7f5895ece136b6b46b0dcad9b93166d8a4c0181b9d94e0dad766f"
    sha256 cellar: :any_skip_relocation, ventura:       "34533dee1aa41dabcde02803ddba5b01f22c7debf8feb2fc6d2ec66e04f55f90"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "ae2126c38dd3ad1e87b89a4e0a48d5853828461d7be06bc2cb2a91a2f22ff32c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d9c63ff2e75b42d7fe93db0d3ecfe9eef35a04804a1603acab359f54691e7cea"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.108.0/clotr_0.108.0_darwin_arm64.tar.gz"
      sha256 "43c5c71d2352f5597fcf5f38516f527e13fb56c92782f3393833fa9c7a9bb45e"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.108.0/clotr_0.108.0_darwin_amd64.tar.gz"
      sha256 "a8950c3df65c8ea721ee7446ffe1e4ca2381860d82d7f42112d60cfba0579444"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.108.0/clotr_0.108.0_linux_arm64.tar.gz"
      sha256 "f93376cda8ea9f8e3ad35a9b1eac6e0d77f536e490ef0cc5656a634a73c0a41a"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.108.0/clotr_0.108.0_linux_amd64.tar.gz"
      sha256 "ab13555c5834ef64b89a547c331ede192c048c54b87efee47cc4e87a159acc10"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
