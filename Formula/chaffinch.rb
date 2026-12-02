class Chaffinch < Formula
  desc "Merge count streams and sparse gradient sums"
  homepage "https://github.com/Rahulchaube1/blyx-chaffinch"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-chaffinch/releases/download/v0.2.2/chaffinch-macos-arm64.tar.gz"
    sha256 "8e0f5981a815de7f4bbbbc3efc340f9b43a99e40f8c3f84dcf38e29f7dbf665a"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-chaffinch/releases/download/v0.2.2/chaffinch-linux-x64.tar.gz"
    sha256 "3fd74b5e7a3c314f303ed2fcc6e33076d0d9f90c40398860e8d260b8ce7f4f7c"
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
