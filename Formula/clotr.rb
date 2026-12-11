class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.112.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "56a46a6d8a37565a18b0b0b612b7bbb5839126ba2369ce1566d621c87ad1740b"
    sha256 cellar: :any_skip_relocation, ventura:       "5d1a613680ddab135e6bcd6d534bf1f557c0bd9928cdae08f97eddcc33e394ec"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "d4b192e7393f5ef4364a2d9e5af0675a113951c1d0b8e1c301e1f3a128fd5bac"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d5d443d2c9c172c91c9f5382c69fc50c0132072979a4cb9267c74036ed39f05e"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.112.1/clotr_0.112.1_darwin_arm64.tar.gz"
      sha256 "21d2b3978befdee5a883a4e8eae4da64c20d83b8f5264c2810917ac72a443922"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.112.1/clotr_0.112.1_darwin_amd64.tar.gz"
      sha256 "e7de98af8f5fee5826ea7bdfb892b30f1c3aa84cd7bbc6d9114aaa430ef7d6b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.112.1/clotr_0.112.1_linux_arm64.tar.gz"
      sha256 "4b687ce07eae104204efd519c7d3abceb476a45032363af64d61b8c3615900e7"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.112.1/clotr_0.112.1_linux_amd64.tar.gz"
      sha256 "1143de3453225ebb9cbc3ada3d4765a2b0974081fb201c3e628513da9434e1e9"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
