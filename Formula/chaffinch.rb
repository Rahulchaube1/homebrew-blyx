class Chaffinch < Formula
  desc "Merge count streams and sparse gradient sums"
  homepage "https://github.com/Rahulchaube1/blyx-chaffinch"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-chaffinch/releases/download/v0.4.0/chaffinch-macos-arm64.tar.gz"
    sha256 "edcc0eb25f6ca7b40200614cc00e805b14f91f6ab89d4fa998c7cfa62df18c70"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-chaffinch/releases/download/v0.4.0/chaffinch-linux-x64.tar.gz"
    sha256 "aa3be38cb4599bd9b5134cc54a93d999ab06418b8e917eef8e9b6fef19b088b9"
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
