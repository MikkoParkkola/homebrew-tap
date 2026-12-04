# typed: false
# frozen_string_literal: true

# Updated by TRVL's scripts/release/update-homebrew-formula.rb and this tap's
# scripts/update_trvl_formula.rb. Versions are inferred from the release URLs.
class Trvl < Formula
  desc "AI travel agent: flights, hotels and transport via MCP, no API keys"
  homepage "https://github.com/MikkoParkkola/trvl"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.30.0/trvl_1.30.0_darwin_amd64.tar.gz"
      sha256 "c01d3c041cd1622e518fe93ced3bb06c5754c4b858013fe80ff4f8a6325c27d2"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.30.0/trvl_1.30.0_darwin_arm64.tar.gz"
      sha256 "8cc03db6caee5374a339b6407a85f23d15beca2ddb2c5eca655efef4232099c8"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.30.0/trvl_1.30.0_linux_amd64.tar.gz"
      sha256 "e6bc0bf64d6fa7bf299b82fb5302fa4808683e0afcc7081ded03744dd8d8fdde"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.30.0/trvl_1.30.0_linux_arm64.tar.gz"
      sha256 "7aa86312e1761b4b1d4295d01b5b96941e73d55da2964161f2494527137f5029"
      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  def caveats
    <<~EOS
      Run `trvl mcp install` to connect trvl to Claude Desktop, Cursor,
      Windsurf, Codex, VS Code Copilot, Zed, or another MCP client.
    EOS
  end

  test do
    system bin/"trvl", "version"
  end
end
