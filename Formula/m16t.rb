class M16t < Formula
  desc "Validate, link, and render Markdown specifications"
  homepage "https://github.com/mbarakaja/m16t"
  license "MIT"

  on_arm do
    url "https://github.com/mbarakaja/m16t/releases/download/v0.0.2/m16t-0.0.2-macos-arm64.tar.gz"
    sha256 "cf589bbfff04fb31dbbea39f2871dbadb872e30f42d00312fa13979bbacbf934"
  end

  on_intel do
    url "https://github.com/mbarakaja/m16t/releases/download/v0.0.2/m16t-0.0.2-macos-x86_64.tar.gz"
    sha256 "06d0ee7b6d3565eb99442b2ddb0f86fe26b54c963e9596bfb10ffe93e0580790"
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
