class Nab < Formula
  desc "Give it any URL and get structured text that an LLM can read"
  homepage "https://github.com/MikkoParkkola/nab"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.17.0/nab-aarch64-apple-darwin"
      sha256 "668ee43a3f46cf7d1d1828f44c3a93c77237b8cfecf88916aabb9090cddd2cfb"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.17.0/nab-x86_64-apple-darwin"
      sha256 "b3278a5ee3994d984e2450bffb0d9577e8f24791b63f75a753e4226884cd1727"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.17.0/nab-aarch64-unknown-linux-gnu"
      sha256 "0e2a5cefe0600430425859399a86c8954f9f9463bbdf72a17fec991c67499bbf"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.17.0/nab-x86_64-unknown-linux-gnu"
      sha256 "6d355ae16161e41957f0136c1e2ae27f4ca83f1f049c19b22989efca36e4285f"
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
