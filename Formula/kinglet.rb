class Kinglet < Formula
  desc "Plan HTTP ranges and tensor checkpoint slices"
  homepage "https://github.com/Rahulchaube1/blyx-kinglet"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-kinglet/releases/download/v0.4.1/kinglet-macos-arm64.tar.gz"
    sha256 "946f857319335e79107255c4804d060798d3c25d4d10431db8083f203107b455"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-kinglet/releases/download/v0.4.1/kinglet-linux-x64.tar.gz"
    sha256 "596f94e63bb772d68a8edc2c674df5cd5e97b1e238f8dd63f2e397c759b21695"
  end

  def install
    bin.install "kinglet"
    pkgshare.install Dir["*.blyx"], "Blyx.toml", "SCALE.md"
  end

  test do
    assert_equal "kinglet #{version}", shell_output("#{bin}/kinglet --version").strip
    assert_match '"length":6', shell_output("#{bin}/kinglet range 2199023255552 2 1073741824 1099511627774 5 1")
  end
end
