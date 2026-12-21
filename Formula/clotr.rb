class Clotr < Formula
  desc "Read-only multi-model agent CLI for infrastructure diagnostics"
  homepage "https://github.com/agardenat/clotr"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/agardenat/clotr/releases/download/v0.117.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "32827707be6bf1cc6b3e4014f0da47102e970accd1f7b8dc48cca6302ec15288"
    sha256 cellar: :any_skip_relocation, ventura:       "8233006ad2c7613b39db25acdc0f9bbf1dd797a1feeb7bd04c6d83de81149c3b"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "341532f94d76b072eaa0af526820b5eea1d912496538efc673e58b43dd4ff86d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1fddee6afc4559e2ac91b8d4aed85ab7a3ae77ffaa4d6ddb1814e0ce3e15abbb"
  end

  on_macos do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.0/clotr_0.117.0_darwin_arm64.tar.gz"
      sha256 "7fe86fc49c90b47cda2b433255daf22b3d4b458abf9bced1d15f38698ad7f08e"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.0/clotr_0.117.0_darwin_amd64.tar.gz"
      sha256 "35dcc129764708fc4fcba9143a0c569ce7af7037eac05800475c0d6f02bea41e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.0/clotr_0.117.0_linux_arm64.tar.gz"
      sha256 "b0cf01f1a8c30fd59430317ad68c51bb041401efdc880e4d10ca7cfb0f1349e5"
    end
    on_intel do
      url "https://github.com/agardenat/clotr/releases/download/v0.117.0/clotr_0.117.0_linux_amd64.tar.gz"
      sha256 "01586f90825399f656b511c9bcd6bcad08f76e21b3a1e446c1aa775856f36edd"
    end
  end

  def install
    bin.install "clotr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clotr version")
  end
end
