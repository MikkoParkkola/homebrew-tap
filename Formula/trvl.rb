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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.34.0/trvl_1.34.0_darwin_amd64.tar.gz"
      sha256 "a31b21ee9cdbbb70eb9c05bb4b8364e0f2ac67fdf05e1858df6a122bd777461f"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.34.0/trvl_1.34.0_darwin_arm64.tar.gz"
      sha256 "c6323fe96d8b584d5db00c7d98679eeff3064e3a38a5e79762b9760e2052a73d"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.34.0/trvl_1.34.0_linux_amd64.tar.gz"
      sha256 "c26f03756dd761b5f7c8421d90776661fee3fc5344cb0fc118806428ca3265b4"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.34.0/trvl_1.34.0_linux_arm64.tar.gz"
      sha256 "f115dd00eb3d4024b379928774e8bb1d7d03bf47d34393abeeba44bb540a698a"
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
