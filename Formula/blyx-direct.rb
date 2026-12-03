require "fileutils"

class BlyxDirect < Formula
  desc "Self-hosted Blyx compiler for x86-64 Linux"
  homepage "https://www.blyx-lang.space/download#direct"
  url "https://github.com/Rahulchaube1/blyx-direct/releases/download/v0.4.0/blyxc-direct-linux-x86_64.tar.gz"
  version "0.4.0"
  sha256 "5a7eb602e8ebc905d396947978656d160a04869797d7fa9cafd54047ec67e069"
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
  end
end
