class Albatross < Formula
  desc "Plan build capacity and sharded model training memory"
  homepage "https://github.com/Rahulchaube1/blyx-albatross"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-albatross/releases/download/v0.4.0/albatross-macos-arm64.tar.gz"
    sha256 "3546a963cb28cb6d5d56bfb0be277d1509cf4ef4078c2e3d5215918810e27b53"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-albatross/releases/download/v0.4.0/albatross-linux-x64.tar.gz"
    sha256 "04f046204b31d304245c60cd28f74f09e41aee2e0f12a05298d67295358941e6"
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
