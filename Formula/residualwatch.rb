class Residualwatch < Formula
  desc "Detect sustained changes in prediction errors against a reference period"
  homepage "https://github.com/Rahulchaube1/blyx-residualwatch"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-residualwatch/releases/download/v0.3.1/residualwatch-macos-arm64.tar.gz"
    sha256 "e13719f23254c9ffe647e17d204cdbcc5ee0b78c1b5e8ff53f98285ef2945f53"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-residualwatch/releases/download/v0.3.1/residualwatch-linux-x64.tar.gz"
    sha256 "cf60dcc02e7dae808ad8db28209c8d3c8d8e2b6a6cbea0f7ee73c800f4e92e4e"
  end

  def install
    bin.install "residualwatch"
    pkgshare.install "fixtures"
  end

  test do
    assert_equal "residualwatch #{version}", shell_output("#{bin}/residualwatch --version").strip
    assert_match '"alert":false', shell_output("#{bin}/residualwatch #{pkgshare}/fixtures/steady.csv --reference 3")
    assert_match '"first_alert_row":5', shell_output("#{bin}/residualwatch #{pkgshare}/fixtures/shift.csv --reference 3 --limit 3", 1)
  end
end
