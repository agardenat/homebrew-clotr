class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.105.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "cb5b45744a7ec582c846275e2073342d982e8d63c3d9214f43480f1e5c56ed9a"
    sha256 cellar: :any_skip_relocation, ventura:       "5a47c651365482ff18fe1ded0fdf141ae120d7939fbf71dbef70e22012555901"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "bae49b4fab7d8d3c772cbfc4c3546d3759d08d3a6a972e40eb95f4b34448c5e1"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "06c449b5efd5d041cdc3487664c599c25d4eafd7ac1578ff6e2266fcaff2d403"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.105.0/clotr_0.105.0_darwin_arm64.tar.gz"
      sha256 "6365baf68ef736b0e5bd29568c59d1bda8011a3ec09817d459bbf9b8d793081d"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.105.0/clotr_0.105.0_darwin_amd64.tar.gz"
      sha256 "350a15e78acb3c66b5234dc263a06e81bbd120c43462fce022380135688e43b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.105.0/clotr_0.105.0_linux_arm64.tar.gz"
      sha256 "7975a1990eb46291df6530f93dbc28364e5642df9266ab5105235ce3abd3996a"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.105.0/clotr_0.105.0_linux_amd64.tar.gz"
      sha256 "f85f6d884a51c34a60a7dfbe48407dde9a89a2eb2487159c5aa74922006516cd"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
