require "fileutils"

class BlyxDirect < Formula
  desc "Self-hosted Blyx compiler for x86-64 Linux"
  homepage "https://www.blyx-lang.space/download#direct"
  url "https://github.com/Rahulchaube1/blyxxxx/releases/download/direct-v0.2.0/blyxc-direct-linux-x86_64.tar.gz"
  version "0.2.0"
  sha256 "4a89f10fdce9b3ce6f981fea9fe810b23e55a1f5264537ab82a25c39ad25567d"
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
  end
end
