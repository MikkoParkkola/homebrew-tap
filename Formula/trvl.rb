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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.41.0/trvl_1.41.0_darwin_amd64.tar.gz"
      sha256 "f5242918d86af92d47d860274ff86294bb955a26c9a52e18a1686a0b385ec8e4"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.41.0/trvl_1.41.0_darwin_arm64.tar.gz"
      sha256 "9cee6e1879212f3e09ae9e0407dd27b4a2324556980bacb5f0cebdf10588a3eb"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.41.0/trvl_1.41.0_linux_amd64.tar.gz"
      sha256 "570970999e554c40501af9a91cd59f2c3999fb5433e2120243b3b813e724b545"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.41.0/trvl_1.41.0_linux_arm64.tar.gz"
      sha256 "7ae7bf082a06aee2eec035f75a740260c94a37a15d1f6b89d5175f43018ddc46"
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
