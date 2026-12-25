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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.36.0/trvl_1.36.0_darwin_amd64.tar.gz"
      sha256 "db496455eb14124a1368e8ac8a5fb216b66b44d6acad56dba51028571285927e"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.36.0/trvl_1.36.0_darwin_arm64.tar.gz"
      sha256 "49056683224eea7fdc267a39fffacbb5d7e1e185bb123ecbf01f28b3314d8119"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.36.0/trvl_1.36.0_linux_amd64.tar.gz"
      sha256 "8e2e3f0943e53f75bfb8583a65520b3932c737811da68bb80ed7a3a9fc06aefb"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.36.0/trvl_1.36.0_linux_arm64.tar.gz"
      sha256 "00b6ccfab1c17dd41bf32af045d683473c804ba5eecdc9737ab043022970454b"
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
