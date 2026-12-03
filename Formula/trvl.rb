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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.29.1/trvl_1.29.1_darwin_amd64.tar.gz"
      sha256 "74a265514fdd98541c58089cc4d8142bff6f2f7ae2035304d905dff522d2354a"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.29.1/trvl_1.29.1_darwin_arm64.tar.gz"
      sha256 "2128d8d22b6b52e9784cc0947419369bb68e5c81cf2ada09841c056ae242f54c"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.29.1/trvl_1.29.1_linux_amd64.tar.gz"
      sha256 "1045741023ea113cbfea54c7485178034537d86b2c763433be9c450754ec3274"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.29.1/trvl_1.29.1_linux_arm64.tar.gz"
      sha256 "1dc7d8f3239ff202c398cde6427ad2f16a8c7f52ef7156446b507696c034b255"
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
