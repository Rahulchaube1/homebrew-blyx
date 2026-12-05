class Linearfit < Formula
  desc "Fit linear, ridge and factored bilinear regressions in Blyx"
  homepage "https://github.com/Rahulchaube1/blyx-linearfit"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-linearfit/releases/download/v0.4.1/linearfit-macos-arm64.tar.gz"
    sha256 "79eae6fe0d8459aa681d561289a9da48ed1e736c33b91b57aee2d5ca968a8e07"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-linearfit/releases/download/v0.4.1/linearfit-linux-x64.tar.gz"
    sha256 "5e26e12184533f4608bf8200a02aa73967786ede925ec0ddf343077be77052c8"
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
