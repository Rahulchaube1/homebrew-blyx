class Modelgate < Formula
  desc "Compare paired classifier predictions and fail CI on a regression"
  homepage "https://github.com/Rahulchaube1/blyx-modelgate"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/Blyx-lang-space/blyx-modelgate/releases/download/v0.3.0/modelgate-macos-arm64.tar.gz"
    sha256 "edb9594e636882a461271f73531edd0b002bd5403114fcf548e421beb5505366"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/Blyx-lang-space/blyx-modelgate/releases/download/v0.3.0/modelgate-linux-x64.tar.gz"
    sha256 "52c846cf57a8ea3ac0d0194de2efd74f3f95cf86972405fc694fdacd3bec6c76"
  end

  def install
    bin.install "modelgate"
    pkgshare.install "fixtures"
  end

  test do
    assert_match '"pass":true', shell_output("#{bin}/modelgate #{pkgshare}/fixtures/improved.csv")
    assert_match '"pass":false', shell_output("#{bin}/modelgate #{pkgshare}/fixtures/regression.csv --fn-cost 5", 1)
  end
end
