class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.114.8"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "b18b4c12a14afc0414c5b82bb6e7aa999840c32ca4804fc50915382c61a63742"
    sha256 cellar: :any_skip_relocation, ventura:       "fbbd552626b850c92c7dbd1802a118d56b63b752465a6e0ffa2c97a1fbdf723f"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "779a42d0fdca4ed01061ae37ecf7d776951a442bf9ff1d25a0f3f88180a1a58e"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ffd32f1c929568cc218de785a110ee2e5f0e140f6214837129cd7ee8b1446a91"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.8/clotr_0.114.8_darwin_arm64.tar.gz"
      sha256 "c586f2a3d65cda819703866152d179d0f253053cf7a78f0bf7d1df54ec12a78d"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.8/clotr_0.114.8_darwin_amd64.tar.gz"
      sha256 "bafa048f992c8aab8f107109f694dd65b91443da07fe2b7893b62330f869ce74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.8/clotr_0.114.8_linux_arm64.tar.gz"
      sha256 "8471534b879fd640846c2c818c3a94e2a1159a207d7d8c31f15e83d310b84304"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.114.8/clotr_0.114.8_linux_amd64.tar.gz"
      sha256 "ab564b0e9afbf408215f68cf49fb153d6c4e10bccf28579d3322cc4ddd9155e3"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
