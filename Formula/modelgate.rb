class Modelgate < Formula
  desc "Compare paired classifier predictions and fail CI on a regression"
  homepage "https://github.com/Rahulchaube1/blyx-modelgate"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-modelgate/releases/download/v0.1.3/modelgate-macos-arm64.tar.gz"
    sha256 "ec0bfe91677f3405493c03be9e763ea2ed56fcdfc6a9fd2eba666da72cca00c6"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-modelgate/releases/download/v0.1.3/modelgate-linux-x64.tar.gz"
    sha256 "263c823166eb05022de2285c3cac2ca1a5f08d8f415bcd6b815e6f41a4caeb17"
  end

  def install
    bin.install "modelgate"
    pkgshare.install "fixtures"
  end

  test do
    assert_match '"pass":true', shell_output("#{bin}/modelgate #{pkgshare}/fixtures/improved.csv")
    assert_match '"pass":false', shell_output("#{bin}/modelgate #{pkgshare}/fixtures/regression.csv --fn-cost 5", 1)
  end
end
