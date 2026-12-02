class Albatross < Formula
  desc "Plan build capacity and sharded model training memory"
  homepage "https://github.com/Rahulchaube1/blyx-albatross"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-albatross/releases/download/v0.2.2/albatross-macos-arm64.tar.gz"
    sha256 "91806a4629dbbb36abf3007a7bf5e0d9a24f7857d921aa8e74e59bd37615d6d9"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-albatross/releases/download/v0.2.2/albatross-linux-x64.tar.gz"
    sha256 "c721ad23e3076b7aea22b88414c9410c2d7a36363dbfcf7083584ffe6ef5723c"
  end

  def install
    bin.install "albatross"
    pkgshare.install Dir["*.blyx"], "Blyx.toml", "SCALE.md"
  end

  test do
    assert_equal "albatross #{version}", shell_output("#{bin}/albatross --version").strip
    assert_equal "68719476736", shell_output("#{bin}/albatross state 2199023255552 512 0 3 2 2 12").strip
  end
end
