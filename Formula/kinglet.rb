class Kinglet < Formula
  desc "Plan HTTP ranges and tensor checkpoint slices"
  homepage "https://github.com/Rahulchaube1/blyx-kinglet"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Rahulchaube1/blyx-kinglet/releases/download/v0.3.0/kinglet-macos-arm64.tar.gz"
    sha256 "8c4f1198818274cd6f6845e391512eab3115f206f2aecac12c239bebc06257f9"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Rahulchaube1/blyx-kinglet/releases/download/v0.3.0/kinglet-linux-x64.tar.gz"
    sha256 "50d32923cfb7de49fa03064fbf0613883527f3ed41cf84917d30ed9aa9b68b66"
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
