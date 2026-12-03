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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.29.0/trvl_1.29.0_darwin_amd64.tar.gz"
      sha256 "40b736b89f2e63d278b4f746216c784ce23ff06bd9ccb3fabed43d2928b1d0ab"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.29.0/trvl_1.29.0_darwin_arm64.tar.gz"
      sha256 "dc1af7e486a2ffa73a9e2306a49af33977945f066b84c31d2fc3b4cca5d2e6a5"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.29.0/trvl_1.29.0_linux_amd64.tar.gz"
      sha256 "89f1010c880884d106ae4293847d91d81aea4a9fb0d31b20f0483ff6d21c0a4c"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.29.0/trvl_1.29.0_linux_arm64.tar.gz"
      sha256 "4d97daa84af103923bfe50b019fcaabf5d2e116353e175c53c5e67dd33751979"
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
