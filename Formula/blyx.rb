class Blyx < Formula
  desc "Compiler and interpreter for the Blyx programming language"
  homepage "https://www.blyx-lang.space/"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyxxxx/releases/download/v0.4.0/blyx-v0.4.0-aarch64-apple-darwin.tar.gz"
    sha256 "26d96331403cc9ce293ead949796c7db607af0a90114e244654d0d68332d9ce1"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyxxxx/releases/download/v0.4.0/blyx-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "25b69ebad6d671d60264e17113a73fc8630c40b166d49075528f3baa916642f1"
  end

  def install
    bin.install "blyxc"
  end

  test do
    assert_equal "blyxc #{version}", shell_output("#{bin}/blyxc --version").strip
    (testpath/"hello.blyx").write "fn main() { println!(6 * 7); }"
    assert_equal "42", shell_output("#{bin}/blyxc run hello.blyx").strip
    (testpath/"deadline.blyx").write <<~BLYX
      use std::rt;
      fn main() {
          let target = clock_ns() + 1000000;
          deadline_wait(target);
          println!(clock_ns() >= target);
      }
    BLYX
    assert_equal "true", shell_output("#{bin}/blyxc run deadline.blyx").strip
  end
end
