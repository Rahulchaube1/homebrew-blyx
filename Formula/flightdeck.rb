class Flightdeck < Formula
  desc "Export single- and multi-shape StableHLO graphs and estimate graph I/O"
  homepage "https://github.com/Blyx-lang-space/blyx-flightdeck"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-flightdeck/releases/download/v0.4.0/flightdeck-macos-arm64.tar.gz"
    sha256 "43725c634fd2450d65186db949aa4462071deda36dc294d4e40c3aa5a08087a1"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-flightdeck/releases/download/v0.4.0/flightdeck-linux-x64.tar.gz"
    sha256 "fe24960385167100cb659aa7c85aad9155c1bd251c4b7c19c0447850c89ba24b"
  end

  def install
    bin.install "flightdeck"
  end

  test do
    assert_equal "flightdeck #{version}", shell_output("#{bin}/flightdeck --version").strip
    assert_equal 50, shell_output("#{bin}/flightdeck list").lines.uniq.size
    plan = shell_output("#{bin}/flightdeck plan adamw-step 2 3")
    assert_equal ["input_bytes\toutput_bytes\ttotal_bytes", "192\t72\t264"], plan.lines.map(&:chomp)
    assert_equal "528", shell_output("#{bin}/flightdeck peak-io adamw-step 2x3 3x4 2x3").lines.last.chomp
    graph = shell_output("#{bin}/flightdeck bundle adamw-step 2x3 1x4 2x3")
    assert_equal %w[main_2x3 main_1x4], graph.scan(/func\.func @(\w+)\(/).flatten
  end
end
