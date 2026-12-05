class Modelgate < Formula
  desc "Compare paired classifier predictions and fail CI on a regression"
  homepage "https://github.com/Rahulchaube1/blyx-modelgate"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-modelgate/releases/download/v0.3.1/modelgate-macos-arm64.tar.gz"
    sha256 "e7ec465c2ff6ceb6dbe9aba9ef57a7c1b6d86d40319fbec0783a42f8efc5457b"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-modelgate/releases/download/v0.3.1/modelgate-linux-x64.tar.gz"
    sha256 "b04de1bac1965609f56ab86c151e25f32ee8d9270edc86e30fab198b7dd772e0"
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
