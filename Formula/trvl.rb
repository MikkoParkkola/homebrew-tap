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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.42.0/trvl_1.42.0_darwin_amd64.tar.gz"
      sha256 "1bb2e295cb3ef584d40daf26bd9b040ce9015c77ce2eb4bb87a49710dd1b07e6"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.42.0/trvl_1.42.0_darwin_arm64.tar.gz"
      sha256 "1da4d4c2143a5bb04d763a5f6905b1398db699e042313c112cc8fc8e3ff5e3d5"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.42.0/trvl_1.42.0_linux_amd64.tar.gz"
      sha256 "46deee8016c399d5eb21dcf52ceb9495252867c5fb6b00882040e8424d5f3c3b"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.42.0/trvl_1.42.0_linux_arm64.tar.gz"
      sha256 "1f9a9e7cca6e236b567e3aa19d80cab873826f0da10018612bec94aca67aff0b"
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
