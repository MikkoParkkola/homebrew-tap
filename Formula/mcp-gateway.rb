class McpGateway < Formula
  desc "Universal MCP gateway — single port for all your MCP servers, ~95% token savings"
  homepage "https://github.com/MikkoParkkola/mcp-gateway"
  # Required because the artifact basename ends in the architecture (arm64/x86_64),
  # which a clean Homebrew install can otherwise mis-detect as the version.
  version "3.5.3"
  # Mixed, per-file licensing (PolyForm-Noncommercial default + MIT core);
  # SPDX can't express it. See LICENSES.md / COMMERCIAL.md.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/MikkoParkkola/mcp-gateway/releases/download/v3.5.3/mcp-gateway-darwin-arm64"
      sha256 "c2bd2853f4fc6203f5ecaf85f23c8853a864b3c5ceac299b27c69181c10a9471"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/mcp-gateway/releases/download/v3.5.3/mcp-gateway-darwin-x86_64"
      sha256 "626a34c0e1ad2bdaf4e567aed997b33547c088bf37b365f306ea3e0d14a00192"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MikkoParkkola/mcp-gateway/releases/download/v3.5.3/mcp-gateway-linux-aarch64"
      sha256 "882bdf7d37a1ccf779f9441be1588a6b9f3074e62663099a8b2563f861e4f140"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/mcp-gateway/releases/download/v3.5.3/mcp-gateway-linux-x86_64"
      sha256 "75ea21af454fee619c3bbb16bf0c1ac12af22df4e2121ce864c2b00084e68fe7"
    end
  end

  def install
    if OS.mac?
      if Hardware::CPU.arm?
        bin.install "mcp-gateway-darwin-arm64" => "mcp-gateway"
      else
        bin.install "mcp-gateway-darwin-x86_64" => "mcp-gateway"
      end
    elsif OS.linux?
      if Hardware::CPU.arm?
        bin.install "mcp-gateway-linux-aarch64" => "mcp-gateway"
      else
        bin.install "mcp-gateway-linux-x86_64" => "mcp-gateway"
      end
    end
  end

  def caveats
    <<~CAVEATS
      Licensing: mcp-gateway uses mixed, per-file licensing; the runnable
      gateway is PolyForm Noncommercial 1.0.0. Commercial use requires a
      license. See https://github.com/MikkoParkkola/mcp-gateway/blob/main/COMMERCIAL.md
    CAVEATS
  end

  test do
    assert_match version.to_s, shell_output("#{bin/"mcp-gateway"} --version")
  end
end
