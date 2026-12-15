class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.114.6"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "755242c7c4ed320ec895a9218b7bbd712e8637b5bf174946ed7a3650e655c036"
    sha256 cellar: :any_skip_relocation, ventura:       "ba0df66f9602bccf4a5afe8d45cdcde0c87e103a35dae1ff4f5dabf0d5f1aa12"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "18e8648d033a8e20b584564e19f6876810bed85e2f75424881797312aec34dd1"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5e6c2f1d28b6363b31df807ecd1711e1744c67ac87dc718307e01f172fc9078a"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.6/clotr_0.114.6_darwin_arm64.tar.gz"
      sha256 "c58a781cbd14878bb5cf50e3fb923731e585aafac6dcd7b3320556b8281789b4"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.6/clotr_0.114.6_darwin_amd64.tar.gz"
      sha256 "8e31f0ef223046e09800918a11ab77e9c617acd80fbeb01e18d09874145bdb0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.6/clotr_0.114.6_linux_arm64.tar.gz"
      sha256 "05af5fcaf037bb6590f60e8f410f4fb70750c144da82ff3d00486a6d8b05e983"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.6/clotr_0.114.6_linux_amd64.tar.gz"
      sha256 "48805b71d86134d1d7d002f5401120a70b4683000189792d06732bf20a9640c0"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
