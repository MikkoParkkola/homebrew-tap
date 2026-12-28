class Axterminator < Formula
  desc "Background-first macOS GUI automation with MCP server support"
  homepage "https://github.com/MikkoParkkola/axterminator"
  url "https://github.com/MikkoParkkola/axterminator/archive/refs/tags/v0.12.1.tar.gz"
  sha256 "f82607ad16b186358d4545c60dc0ff683798d622eb217ed6a3b767a8c6843101"
  license :cannot_represent

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install",
      "--locked",
      "--features", "cli",
      "--root", prefix,
      "--path", "."
  end

  test do
    assert_match "accessibility", shell_output("#{bin}/axterminator check")
  end
end
