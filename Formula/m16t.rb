class M16t < Formula
  desc "Validate, link, and render Markdown specifications"
  homepage "https://github.com/mbarakaja/m16t"
  license "MIT"

  on_arm do
    url "https://github.com/mbarakaja/m16t/releases/download/v0.0.1/m16t-0.0.1-macos-arm64.tar.gz"
    sha256 "4835230b226641147f871645a9914d10db1e13372531ee8c60a6c1f25bca4cc8"
  end

  on_intel do
    url "https://github.com/mbarakaja/m16t/releases/download/v0.0.1/m16t-0.0.1-macos-x86_64.tar.gz"
    sha256 "05a9d10374f50567750c358058d693b43c4bef3f1096c6e65bbb8fdca3f9665c"
  end

  depends_on :macos

  def install
    bin.install "m16t", "m16t-lsp"
    pkgshare.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_equal "m16t #{version}", shell_output("#{bin}/m16t --version").strip
    assert_equal "m16t-lsp #{version}", shell_output("#{bin}/m16t-lsp --version").strip
  end
end
