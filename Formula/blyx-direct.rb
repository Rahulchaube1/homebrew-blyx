require "fileutils"

class BlyxDirect < Formula
  desc "Self-hosted Blyx compiler for x86-64 Linux"
  homepage "https://www.blyx-lang.space/download#direct"
  url "https://github.com/Blyx-lang-space/blyx-direct/releases/download/v0.5.0/blyxc-direct-linux-x86_64.tar.gz"
  version "0.5.0"
  sha256 "43a9527477e586d44239ed3d7b682a7f9fa173c0612798b5b613d8f000147f34"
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
  end
end
