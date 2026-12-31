class Nab < Formula
  desc "Give it any URL and get structured text that an LLM can read"
  homepage "https://github.com/MikkoParkkola/nab"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.17.1/nab-aarch64-apple-darwin"
      sha256 "f899c71ccc9e2541e71920b431552b77b8105fee37a225740fe257db92320f29"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.17.1/nab-x86_64-apple-darwin"
      sha256 "9e8ecca43d206bfbc93d5aadac7bd9211babfcb930e7c72150662935b2ca06c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.17.1/nab-aarch64-unknown-linux-gnu"
      sha256 "87ec36a182633c8cfa6cc0e227570533df5f52ba24e4bd921d610a78767ad161"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.17.1/nab-x86_64-unknown-linux-gnu"
      sha256 "49556b12af39465de34dabdb5a4956d8f870fb1e235d7ae573f9e6738e2d3782"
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
