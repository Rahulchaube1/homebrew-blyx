class Residualwatch < Formula
  desc "Detect sustained changes in prediction errors against a reference period"
  homepage "https://github.com/Rahulchaube1/blyx-residualwatch"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-residualwatch/releases/download/v0.1.1/residualwatch-macos-arm64.tar.gz"
    sha256 "3a064bce9ae3a2a79f6af32d4d778ca93191cb8c8b2657654434b7766931b032"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-residualwatch/releases/download/v0.1.1/residualwatch-linux-x64.tar.gz"
    sha256 "d0e6c25ed07f2d0bb8fcb816a585eb369c898387c21da87334405cbcf4da8371"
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
