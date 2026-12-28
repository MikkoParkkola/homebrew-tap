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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.38.0/trvl_1.38.0_darwin_amd64.tar.gz"
      sha256 "cb6604c8bde894c056b285847a6eaadec6ff680b6a4e23765ca8b48aefc39f15"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.38.0/trvl_1.38.0_darwin_arm64.tar.gz"
      sha256 "d3d19a7bc8f68a494a11291e03cd63a79489a4894eaefcb86a339c8ca1b38339"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.38.0/trvl_1.38.0_linux_amd64.tar.gz"
      sha256 "6ec02761d87789fb5364f725e0ea0a978e5db7d48dca67b32f45726a79aee1fe"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.38.0/trvl_1.38.0_linux_arm64.tar.gz"
      sha256 "26f0843760e00616193fae5142f24c797b9e3d419aa4a0c889e9aebbd26f3af8"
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
