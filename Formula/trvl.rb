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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.30.1/trvl_1.30.1_darwin_amd64.tar.gz"
      sha256 "e85df2f217fe5232fdfa64adc78628e4ac6978ec03f8b36b72fdce3b6bb05419"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.30.1/trvl_1.30.1_darwin_arm64.tar.gz"
      sha256 "8389410497e33b1f44c72e1d280703eefbc886f905c5cf94f104d7a3976d00b7"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.30.1/trvl_1.30.1_linux_amd64.tar.gz"
      sha256 "638ae666365687d5eb8fa05237fe564d9f305d0f41b1503266d635baa0436670"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.30.1/trvl_1.30.1_linux_arm64.tar.gz"
      sha256 "fa911bba9eddf0fd3f12bb2ae7dd5810b095d2af1b0d59a6e7d3e1a41a8c9119"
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
