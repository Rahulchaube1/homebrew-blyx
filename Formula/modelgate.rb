class Modelgate < Formula
  desc "Compare paired classifier predictions and fail CI on a regression"
  homepage "https://github.com/Rahulchaube1/blyx-modelgate"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-modelgate/releases/download/v0.2.0/modelgate-macos-arm64.tar.gz"
    sha256 "98adccaa0ec12f7fd9b75f5badba57da3cad421d4b67e7bb5550a47c5d580401"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-modelgate/releases/download/v0.2.0/modelgate-linux-x64.tar.gz"
    sha256 "bb43092891cc06342ff5f8c7bdbb93a8383a36ea8de5406caaddb2ca56436e42"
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
