class Residualwatch < Formula
  desc "Detect sustained changes in prediction errors against a reference period"
  homepage "https://github.com/Rahulchaube1/blyx-residualwatch"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-residualwatch/releases/download/v0.3.0/residualwatch-macos-arm64.tar.gz"
    sha256 "cf7f9c195bceabc55d5866150aebd249ad4f72c5fa0a857e51c336a2677731e6"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-residualwatch/releases/download/v0.3.0/residualwatch-linux-x64.tar.gz"
    sha256 "88e87bbab5c0558a6c6d9ef89dc5adfbdf0a5945cc97eee695866d7f1e5587ec"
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
