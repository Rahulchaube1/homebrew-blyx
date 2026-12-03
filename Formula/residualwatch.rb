class Residualwatch < Formula
  desc "Detect sustained changes in prediction errors against a reference period"
  homepage "https://github.com/Rahulchaube1/blyx-residualwatch"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-residualwatch/releases/download/v0.2.0/residualwatch-macos-arm64.tar.gz"
    sha256 "241def0bb81e3e591fbce38a48bddc40b0b0f759a2363fbb29bf3f3ad8461796"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-residualwatch/releases/download/v0.2.0/residualwatch-linux-x64.tar.gz"
    sha256 "210cfa9ec3836e95fd953b6b7ed86dfc337764a72182565f5e21831eb62f748d"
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
