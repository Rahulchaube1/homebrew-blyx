class Albatross < Formula
  desc "Plan build capacity and sharded model training memory"
  homepage "https://github.com/Rahulchaube1/blyx-albatross"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-albatross/releases/download/v0.3.0/albatross-macos-arm64.tar.gz"
    sha256 "fdd012511b7c6573fff5c081dff1728449347f616bf9e2dddaf0c55da9457319"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-albatross/releases/download/v0.3.0/albatross-linux-x64.tar.gz"
    sha256 "5adc56ad2aee50dce6236e035935365cb27364b97292fff242936c92ebb54e5d"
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
