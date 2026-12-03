class Flightdeck < Formula
  desc "Export single- and multi-shape StableHLO graphs for 50 Blyx tensor workflows"
  homepage "https://github.com/Rahulchaube1/blyx-flightdeck"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-flightdeck/releases/download/v0.2.1/flightdeck-macos-arm64.tar.gz"
    sha256 "c75551fc644ee30a3dfbd71770bace935cc25f3166389858cd9fbca344f53f67"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-flightdeck/releases/download/v0.2.1/flightdeck-linux-x64.tar.gz"
    sha256 "e63c652d6d4ba43c8267e26a0666dbcb7af40d57f4ae00ba1405b4165655247c"
  end

  def install
    bin.install "flightdeck"
  end

  test do
    assert_equal "flightdeck #{version}", shell_output("#{bin}/flightdeck --version").strip
    assert_equal 50, shell_output("#{bin}/flightdeck list").lines.uniq.size
    graph = shell_output("#{bin}/flightdeck bundle adamw-step 2x3 1x4 2x3")
    assert_equal %w[main_2x3 main_1x4], graph.scan(/func\.func @(\w+)\(/).flatten
  end
end
