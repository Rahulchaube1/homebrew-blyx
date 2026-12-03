class Chaffinch < Formula
  desc "Merge count streams and sparse gradient sums"
  homepage "https://github.com/Rahulchaube1/blyx-chaffinch"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-chaffinch/releases/download/v0.3.0/chaffinch-macos-arm64.tar.gz"
    sha256 "53631aea8035c5f8ded09cb1dd25d92ee8feae15c8ee868257ce631e2693410a"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-chaffinch/releases/download/v0.3.0/chaffinch-linux-x64.tar.gz"
    sha256 "135633d1f8d2c88d3a30ca0e058fb5e25885149c4b68431fc8d1585f953a8b12"
  end

  def install
    bin.install "chaffinch"
    pkgshare.install Dir["*.blyx"], "Blyx.toml", "SCALE.md"
    pkgshare.install "fixtures"
  end

  test do
    assert_equal "chaffinch #{version}", shell_output("#{bin}/chaffinch --version").strip
    assert_match "7,0.25", shell_output("#{bin}/chaffinch reduce 4 #{pkgshare}/fixtures/worker-a.csv #{pkgshare}/fixtures/worker-b.csv")
  end
end
