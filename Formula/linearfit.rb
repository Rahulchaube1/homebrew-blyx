class Linearfit < Formula
  desc "Fit linear, ridge and factored bilinear regressions in Blyx"
  homepage "https://github.com/Rahulchaube1/blyx-linearfit"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-linearfit/releases/download/v0.3.0/linearfit-macos-arm64.tar.gz"
    sha256 "7c6686ec342ed6ca86b48fcaec07bce2d017b8e27d33f77569ec720ee8fb1523"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-linearfit/releases/download/v0.3.0/linearfit-linux-x64.tar.gz"
    sha256 "91b939d347df865fcd45366be3c425c6a0b536461d4da1085b025a1d6d637306"
  end

  def install
    bin.install "linearfit"
    bin.install "pair-study"
    pkgshare.install "bilinear.blyx", "scale_example.blyx", "SCALE.md"
    pkgshare.install "fixtures"
  end

  test do
    assert_match '"updates":48', shell_output("#{bin}/pair-study dense 4")
    assert_equal "linearfit #{version}", shell_output("#{bin}/linearfit --version").strip
    assert_match '"prediction":11', shell_output("#{bin}/linearfit #{pkgshare}/fixtures/line.csv --predict 5")
  end
end
