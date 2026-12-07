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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.32.0/trvl_1.32.0_darwin_amd64.tar.gz"
      sha256 "340e3ffc0b381c217a4de75b4f5c7d54ad7f1d5f6d994b2eb7f51bac583aa110"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.32.0/trvl_1.32.0_darwin_arm64.tar.gz"
      sha256 "044edfabe02cbfef9ca48469b2654c361ec7728785a41aaca48ee3a2dbc47b22"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.32.0/trvl_1.32.0_linux_amd64.tar.gz"
      sha256 "20f98959368e380e9ad9690054bcf9402d1b0b1b989d69cd5fa359383f4dea07"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.32.0/trvl_1.32.0_linux_arm64.tar.gz"
      sha256 "0bb0a0f7977f6dce691d8dbd0967a28a11bc7232d403f80626e0234afed05374"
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
