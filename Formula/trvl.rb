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
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.39.0/trvl_1.39.0_darwin_amd64.tar.gz"
      sha256 "8ca9b995c2373cc8c398fa73034da3259d56cc705b4a91b6ece472c4f6c6f643"

      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.39.0/trvl_1.39.0_darwin_arm64.tar.gz"
      sha256 "659e9154c7a8588af7a8fc1863d6ce6faafbf69e5e376c99aaccf1163f7f6321"

      define_method(:install) do
        bin.install "trvl"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.39.0/trvl_1.39.0_linux_amd64.tar.gz"
      sha256 "158f409c140bfd40356a12fd86775f64244d8aa1cb21f24b63685bfc6570ac87"
      define_method(:install) do
        bin.install "trvl"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/MikkoParkkola/trvl/releases/download/v1.39.0/trvl_1.39.0_linux_arm64.tar.gz"
      sha256 "05db1ab03be349ca5ad86125365fd7e8d0bbf7461c8b3be09829b49f28b9904f"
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
