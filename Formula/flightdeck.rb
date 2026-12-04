class Flightdeck < Formula
  desc "Export single- and multi-shape StableHLO graphs and estimate graph I/O"
  homepage "https://github.com/Blyx-lang-space/blyx-flightdeck"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-flightdeck/releases/download/v0.3.0/flightdeck-macos-arm64.tar.gz"
    sha256 "25192713b328aedfaa48aab33e1ad1d7f6e72464ed010c61cf491358e31af0b0"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-flightdeck/releases/download/v0.3.0/flightdeck-linux-x64.tar.gz"
    sha256 "bb1a7865a211443823fc96d6a2f2e9b5fd4bf380a769fa4325bfe3e813c698ee"
  end

  def install
    bin.install "flightdeck"
  end

  test do
    assert_equal "flightdeck #{version}", shell_output("#{bin}/flightdeck --version").strip
    assert_equal 50, shell_output("#{bin}/flightdeck list").lines.uniq.size
    plan = shell_output("#{bin}/flightdeck plan adamw-step 2 3")
    assert_equal ["input_bytes\toutput_bytes\ttotal_bytes", "192\t72\t264"], plan.lines.map(&:chomp)
    graph = shell_output("#{bin}/flightdeck bundle adamw-step 2x3 1x4 2x3")
    assert_equal %w[main_2x3 main_1x4], graph.scan(/func\.func @(\w+)\(/).flatten
  end
end
