require "fileutils"

class BlyxDirect < Formula
  desc "Self-hosted Blyx compiler for x86-64 Linux"
  homepage "https://www.blyx-lang.space/download#direct"
  url "https://github.com/Blyx-lang-space/blyx-direct/releases/download/v0.6.0/blyxc-direct-linux-x86_64.tar.gz"
  version "0.6.0"
  sha256 "b32125428e372ce74f492e852985789f3683bf40519dc0d33dd18c66d45bf618"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "blyxc" => "blyxc-direct"
    pkgshare.install "compiler.blyx", "examples"
  end

  test do
    assert_equal "blyxc direct #{version}", shell_output("#{bin}/blyxc-direct --version").strip
    system bin/"blyxc-direct", "build", pkgshare/"compiler.blyx", "-o", testpath/"rebuilt"
    assert FileUtils.compare_file(bin/"blyxc-direct", testpath/"rebuilt"), "Direct self-build differs from the installed compiler"
    project = pkgshare/"examples/reading-labels"
    system testpath/"rebuilt", "build", project/"main.blyx", project/"labels.blyx", "-o", testpath/"readings"
    assert_equal ["Log the reading", "Review the change"], shell_output(testpath/"readings").lines.map(&:chomp)
    system testpath/"rebuilt", "build", pkgshare/"examples/packed-reading.blyx", "-o", testpath/"packed"
    assert_equal ["ready: true", "channel: 10", "reading: 300", "ready after toggle: false"],
                 shell_output(testpath/"packed").lines.map(&:chomp)
    system testpath/"rebuilt", "build", pkgshare/"examples/status-policy.blyx", "-o", testpath/"policy"
    assert_equal ["accept", "retry", "investigate", "retry budget exhausted"], shell_output(testpath/"policy").lines.map(&:chomp)
    system testpath/"rebuilt", "build", pkgshare/"examples/range-windows.blyx", "-o", testpath/"windows"
    assert_equal ["0", "4", "8", "12", "9223372036854775807"], shell_output(testpath/"windows").lines.map(&:chomp)
    system testpath/"rebuilt", "build", pkgshare/"examples/branch-count.blyx", "-o", testpath/"counts"
    assert_equal %w[3 3 2], shell_output(testpath/"counts").lines.map(&:chomp)
  end
end
