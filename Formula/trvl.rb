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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.35.0/trvl_1.35.0_darwin_amd64.tar.gz"
      sha256 "d00050545e96786c1f9fdd5c193a85f84ed6c050864ed91c6b69dbfa6c839ffe"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.35.0/trvl_1.35.0_darwin_arm64.tar.gz"
      sha256 "6551ecb083b7724b61eeefacf78007c6b189bcc5b8e3a219a3851a127c80d8fd"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.35.0/trvl_1.35.0_linux_amd64.tar.gz"
      sha256 "d151be8dea057b85e27d027f70597266bf411583c843dcf8cd406c7ee0eb5ba1"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.35.0/trvl_1.35.0_linux_arm64.tar.gz"
      sha256 "2a9d09bcc008648ea154857ee100c1f4bbdeced2bf6d550cdd3ebcf13d9c98dd"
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
