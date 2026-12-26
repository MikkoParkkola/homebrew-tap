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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.37.0/trvl_1.37.0_darwin_amd64.tar.gz"
      sha256 "3e6e22b2a3fd6bea801affd84849494808020175470bb3e3418850b72b95b10c"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.37.0/trvl_1.37.0_darwin_arm64.tar.gz"
      sha256 "6d4e3a610e9ea18d720a0f31141f1a7358930711c7542c85e37616371e72e595"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.37.0/trvl_1.37.0_linux_amd64.tar.gz"
      sha256 "689026a4aafe309c2115ee8d3042de5b54f4e02c802b091d45590f98db4e5bc6"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.37.0/trvl_1.37.0_linux_arm64.tar.gz"
      sha256 "c8c2571f8d77517f4313589ff0a0d92d491cc31f9e026d1ba5320712b8f41ee6"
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
