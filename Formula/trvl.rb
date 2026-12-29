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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.40.0/trvl_1.40.0_darwin_amd64.tar.gz"
      sha256 "818d22c086fab8ad6fd3b342092feb5555d7027160360234d8af2e7929f40a4a"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.40.0/trvl_1.40.0_darwin_arm64.tar.gz"
      sha256 "ee4a5292da8ec55d81b058d97c6af52b944ff8d40121cec6b0e7f38c29138bdc"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.40.0/trvl_1.40.0_linux_amd64.tar.gz"
      sha256 "811d316110a2b313747a597c10061ef0105a1bd6a68dff0b8d06f11e6ad59532"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.40.0/trvl_1.40.0_linux_arm64.tar.gz"
      sha256 "b354bdc0d1f2062dc7865a95e7f8f634fc2b29734dc777be7c7ae93ae404b915"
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
