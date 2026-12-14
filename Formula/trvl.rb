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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.33.0/trvl_1.33.0_darwin_amd64.tar.gz"
      sha256 "c5ef878d7f00f62d2010bc3bb7477ca4b902ed3ba5ea0982df80ec5ad11a9bdb"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.33.0/trvl_1.33.0_darwin_arm64.tar.gz"
      sha256 "756a79df90cf7ea53e9c7bb6cd0628589b4be4c5a6ec19082c013d74b359dc2c"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.33.0/trvl_1.33.0_linux_amd64.tar.gz"
      sha256 "4a5cea3cc027cd6f9fbd7049d1bfa5a7b046482cf053c3abf635e257f51d618a"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.33.0/trvl_1.33.0_linux_arm64.tar.gz"
      sha256 "a49a2a5fff7e34ef96838d373baf8b060bc4fc2ec247145d0b3aa3bd1fda71e0"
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
