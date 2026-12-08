class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.102.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "97bb72c2f89ff2ce563ad20365546260e697eee54410d6e946871ee2e542bc27"
    sha256 cellar: :any_skip_relocation, ventura:       "d74d3fd1359ea5ce1ff43ff2d1658f4a09adf3808ec4b44dfb23a772077a3e17"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "96ea4f1b0d7e3b906542f5fa73a0a34b9bae4a75df4d1bdb2401129d6bc8d8dd"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "821f42b57e6b361494093f62753ffb27efa42a07bbca87f8f1f444ce8f134205"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.102.0/clotr_0.102.0_darwin_arm64.tar.gz"
      sha256 "335d92f67777d17bf023c5907c7e3c834e8b96d885630b84430d002bd9cf22df"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.102.0/clotr_0.102.0_darwin_amd64.tar.gz"
      sha256 "50aa19bcfa5b23ec48451f2648e0cb715c2ee5550709726a0de0fe6ea5af5ed1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.102.0/clotr_0.102.0_linux_arm64.tar.gz"
      sha256 "7baed8653d5f4e6816af7cde02d5ec03b653624197f2881cabf47bdf928dba11"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.102.0/clotr_0.102.0_linux_amd64.tar.gz"
      sha256 "9885ad55803ac2ebd736f174c535951bb62e4d811a5c1334bb73dcc6b4814b85"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
