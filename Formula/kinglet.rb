class Kinglet < Formula
  desc "Plan HTTP ranges and tensor checkpoint slices"
  homepage "https://github.com/Rahulchaube1/blyx-kinglet"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-kinglet/releases/download/v0.2.1/kinglet-macos-arm64.tar.gz"
    sha256 "66fc3cd3fff2bc42d0b2cde3c09536a429ecf3a0990aef9fee95df8b86f6d523"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-kinglet/releases/download/v0.2.1/kinglet-linux-x64.tar.gz"
    sha256 "194acfe643620ed711e47115ed47dab0dc8d340dc28e4c43a21c37d4d6ae1b1c"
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
