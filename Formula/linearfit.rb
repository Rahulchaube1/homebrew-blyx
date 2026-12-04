class Linearfit < Formula
  desc "Fit linear, ridge and factored bilinear regressions in Blyx"
  homepage "https://github.com/Rahulchaube1/blyx-linearfit"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-linearfit/releases/download/v0.4.0/linearfit-macos-arm64.tar.gz"
    sha256 "54a9239d2f0a8e1e61bba5538e523266ff7c2eea01cb975b97c57f9c4e4dcad5"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-linearfit/releases/download/v0.4.0/linearfit-linux-x64.tar.gz"
    sha256 "de4650684220e0c718286f11e46a5fc77e5365837c06e50aae561ad2ce284c55"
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
