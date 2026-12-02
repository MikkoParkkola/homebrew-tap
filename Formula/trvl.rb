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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.28.6/trvl_1.28.6_darwin_amd64.tar.gz"
      sha256 "39de0d5c0abc872cdd4b009587f31e6769b7d4a7004d2a980909eda3efdba814"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.28.6/trvl_1.28.6_darwin_arm64.tar.gz"
      sha256 "48add3ed7cc2e5419eabbcdcdf8e1b7fb5a510963bfe5fb5019a47f0b860c54b"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.28.6/trvl_1.28.6_linux_amd64.tar.gz"
      sha256 "988c0101161984636149158264adc65e861138fe9a8f898de4f14ac94777c48e"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.28.6/trvl_1.28.6_linux_arm64.tar.gz"
      sha256 "8fafb9b1fcf1ae81649f9b80d987c40d303065719d4291180f40a32d79ffd561"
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
