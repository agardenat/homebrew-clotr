class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.116.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "b31d4dba931bf75f67be79503982eb8a156d82dc6ea4a4cb0c9bf0b4e6094470"
    sha256 cellar: :any_skip_relocation, ventura:       "92dcc32a4ff1d164828d40caecf036880282f3ff7a583259b6c24c940779d6b5"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a6935f1c536ef1cdad4bcbcd8be32657ba0159e586018d2cb72cc1d83f85ea0b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "45a3109741f09558845ad84deebb01c9aa0e4ccd0708d79aa4673034f8420118"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.116.0/clotr_0.116.0_darwin_arm64.tar.gz"
      sha256 "0f656921eb70d1867585709cbc5dc785744eb7834b4edd08cdd47f45c732b6ea"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.116.0/clotr_0.116.0_darwin_amd64.tar.gz"
      sha256 "589f5733cb91f67026a53a07054ba03e1b167fca94c06e5baf8cfa3e5715fda9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.116.0/clotr_0.116.0_linux_arm64.tar.gz"
      sha256 "9e6713e6c223207c305993897a4cef8e429c1ff2933edcf58942b58474554fc2"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.116.0/clotr_0.116.0_linux_amd64.tar.gz"
      sha256 "5c6ce0d8bf83813fe293d051f96a52dd8c568f81170e2d4b1fc7d351c1510f0e"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
