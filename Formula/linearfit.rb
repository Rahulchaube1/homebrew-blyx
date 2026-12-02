class Linearfit < Formula
  desc "Fit linear, ridge and factored bilinear regressions in Blyx"
  homepage "https://github.com/Rahulchaube1/blyx-linearfit"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-linearfit/releases/download/v0.2.2/linearfit-macos-arm64.tar.gz"
    sha256 "cba2f54554933a63c889d6ea3b5c851aea3091a1ac4f26b83afdb794683dccf9"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-linearfit/releases/download/v0.2.2/linearfit-linux-x64.tar.gz"
    sha256 "00ef2bedd1396436c6ba677d89e5d1d8cba988bfad6fb187541f3d90be36fae8"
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
