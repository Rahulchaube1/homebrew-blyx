class Kinglet < Formula
  desc "Plan HTTP ranges and tensor checkpoint slices"
  homepage "https://github.com/Rahulchaube1/blyx-kinglet"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-kinglet/releases/download/v0.4.0/kinglet-macos-arm64.tar.gz"
    sha256 "6a4fd415c5fc5b9020b7b3a30653d81e7a48dc05ac857b99d93e170266252c0e"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-kinglet/releases/download/v0.4.0/kinglet-linux-x64.tar.gz"
    sha256 "dc7752aad79f37eb4719e30d3e883af007649ca41e03bf02f18eca1e8a614b90"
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
