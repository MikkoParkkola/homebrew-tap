class Nab < Formula
  desc "Token-optimized HTTP client for LLMs — fetches any URL as clean markdown"
  homepage "https://github.com/MikkoParkkola/nab"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.14.0/nab-aarch64-apple-darwin"
      sha256 "509a1de4ee75eced13bf3ce68a2c4ecdfbcb693da74e363b2d750a73157dfed9"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.14.0/nab-x86_64-apple-darwin"
      sha256 "62bdd7b602719b8b8e7e636f677d172e43030b0857b2a0891eb1cc5152bb94eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.14.0/nab-aarch64-unknown-linux-gnu"
      sha256 "2cb4d8093e32174e69f889e8684609a2ceb4e2c5385a6bbb206cbb4a793bf722"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.14.0/nab-x86_64-unknown-linux-gnu"
      sha256 "a59839bb256f94095b88d5028c6d2923683d07ffebe40a96f27162ec77cfeeaf"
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
