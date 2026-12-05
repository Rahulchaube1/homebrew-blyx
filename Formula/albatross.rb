class Albatross < Formula
  desc "Plan build capacity and sharded model training memory"
  homepage "https://github.com/Rahulchaube1/blyx-albatross"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-albatross/releases/download/v0.4.1/albatross-macos-arm64.tar.gz"
    sha256 "c19a05f9846d3ce44d11b12e6cce06ffc68041508e9fb3c5d454d9a3a38bfabc"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-albatross/releases/download/v0.4.1/albatross-linux-x64.tar.gz"
    sha256 "e32674c782ba0d24596c18edba13ac400bac07f109c7c5612d0727474eb38130"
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
