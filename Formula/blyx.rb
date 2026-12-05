class Blyx < Formula
  desc "Compiler and interpreter for the Blyx programming language"
  homepage "https://www.blyx-lang.space/"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyxxxx/releases/download/v0.5.0/blyx-v0.5.0-aarch64-apple-darwin.tar.gz"
    sha256 "82699848236b455c3cf26059197d959af4d9c2827e10a0adaa936cb7c372d83d"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyxxxx/releases/download/v0.5.0/blyx-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "de79737556858ff410e084c03235d86d52827742a538bee50270ce43cf234360"
  end

  def install
    bin.install "blyxc"
    if OS.linux?
      bin.install "blyxc-selfhost"
      pkgshare.install "share/blyx/compiler.blyx"
    end
  end

  test do
    assert_equal "blyxc #{version}", shell_output("#{bin}/blyxc --version").strip
    (testpath/"hello.blyx").write "fn main() { println!(6 * 7); }"
    assert_equal "42", shell_output("#{bin}/blyxc run hello.blyx").strip
    if OS.linux?
      assert_path_exists pkgshare/"compiler.blyx"
      assert_equal "blyxc direct 0.6.0", shell_output("#{bin}/blyxc-selfhost --version").strip
      system bin/"blyxc", "build", "--backend", "selfhost", "hello.blyx", "-o", "hello"
      assert_equal "42", shell_output("./hello").strip
    end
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
