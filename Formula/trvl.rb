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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.43.0/trvl_1.43.0_darwin_amd64.tar.gz"
      sha256 "4e943e6b6bd0ef2d5892e13b48c2bfe8023cdab53465d6469bc7483b9809de75"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.43.0/trvl_1.43.0_darwin_arm64.tar.gz"
      sha256 "6c3e396235fe2dcb218c74ab14c71a621eaca90c86c639bcb8653c9ba53bd622"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.43.0/trvl_1.43.0_linux_amd64.tar.gz"
      sha256 "06dcf8277912d09588c098cdd9763f163fa2570cd2bfa017d3bf17a6cf312f1a"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.43.0/trvl_1.43.0_linux_arm64.tar.gz"
      sha256 "eff6a99cd8e75a31894cc5af570c81feb04c27306ea1e228a66a1add680562c6"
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
