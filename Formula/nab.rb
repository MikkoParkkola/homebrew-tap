class Nab < Formula
  desc "Give it any URL and get structured text that an LLM can read"
  homepage "https://github.com/MikkoParkkola/nab"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.16.1/nab-aarch64-apple-darwin"
      sha256 "f53e29c718dfefedb4189bbfcab8b4a05154c7c499b1cc246f393b98ed6635e9"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.16.1/nab-x86_64-apple-darwin"
      sha256 "d9d5bb8d13b8f535c74ec136e8db773ab87cef1cc5ffdfe91fa84499f2afa2eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.16.1/nab-aarch64-unknown-linux-gnu"
      sha256 "97fd8ba19ecff0d63a2102586bbac5859069b6ac5ccc1c6d559c6d506f23b081"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nab/releases/download/v0.16.1/nab-x86_64-unknown-linux-gnu"
      sha256 "54f2b1f2e87775ca4c359a466c0c06c7ec882201367a65a300a9d82d0c56f461"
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
