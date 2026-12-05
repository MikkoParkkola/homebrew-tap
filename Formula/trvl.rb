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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.31.0/trvl_1.31.0_darwin_amd64.tar.gz"
      sha256 "120e49565d91710911994670b3018ebc6c46c726c5e4892f19f0cb983d7c6ea5"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.31.0/trvl_1.31.0_darwin_arm64.tar.gz"
      sha256 "02022384f71f961ec131967c68d4871d293f1a12af4631b0b9d6c50324753000"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.31.0/trvl_1.31.0_linux_amd64.tar.gz"
      sha256 "fb16fe558ba2a0ea959b17dd1d6c044c6ea6ed3c7327eb321dbd48b16204ca13"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.31.0/trvl_1.31.0_linux_arm64.tar.gz"
      sha256 "55ed330840d8540f2d770f4301cbe6b57a75b2d351926308af889a5ade5d744c"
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
