class Nab < Formula
  desc "Token-optimized HTTP client for LLMs — fetches any URL as clean markdown"
  homepage "https://github.com/MikkoParkkola/nab"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.15.0/nab-aarch64-apple-darwin"
      sha256 "b324cc56b32844557a56fe74a93b3741736f6fb273a3a17d3c73a086c9e905ad"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.15.0/nab-x86_64-apple-darwin"
      sha256 "b67366024f7a1a1266eadb60f4d3e89a0cd4eacfa913ed77ae5d7206a41c841a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.15.0/nab-aarch64-unknown-linux-gnu"
      sha256 "aec8ab40f28ec60cbb9b4a9109c4b5a020b16e7b07b7bb8223aefb082d806087"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.15.0/nab-x86_64-unknown-linux-gnu"
      sha256 "605b122a4e29e7408a1790630c1e77794ff3ac68956f5f0a6007b7d495fedab8"
    end
  end

  def install
    if OS.mac?
      if Hardware::CPU.arm?
        bin.install "nab-aarch64-apple-darwin" => "nab"
      else
        bin.install "nab-x86_64-apple-darwin" => "nab"
      end
    elsif OS.linux?
      if Hardware::CPU.arm?
        bin.install "nab-aarch64-unknown-linux-gnu" => "nab"
      else
        bin.install "nab-x86_64-unknown-linux-gnu" => "nab"
      end
    end
  end

  test do
    assert_match "nab", shell_output("#{bin}/nab --version")
  end
end
