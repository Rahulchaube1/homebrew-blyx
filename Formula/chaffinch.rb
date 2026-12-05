class Chaffinch < Formula
  desc "Merge count streams and sparse gradient sums"
  homepage "https://github.com/Rahulchaube1/blyx-chaffinch"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-chaffinch/releases/download/v0.4.1/chaffinch-macos-arm64.tar.gz"
    sha256 "326236d608a9ebcd4840b7471b9c3b1a3d4e825b8c70b0c45d8f307cfd792a7b"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-chaffinch/releases/download/v0.4.1/chaffinch-linux-x64.tar.gz"
    sha256 "21d731dc708ddf4fa6401a971360c5a62c82e6fb8b74daf1e1e7505af4e611dd"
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
