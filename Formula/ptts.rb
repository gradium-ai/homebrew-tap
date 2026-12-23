class Ptts < Formula
  desc "Generate speech locally with Phonon"
  homepage "https://github.com/gradium-ai/xn-ptts"
  version "0.10.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.1/ptts-0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "63961312023640d2c941a48352e0e8519f5899e35665c7fdc3cd440f0608a0a3"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.1/ptts-0.10.1-x86_64-apple-darwin.tar.gz"
      sha256 "ee56ecf3ac45e8df523cca190b300f7fd1998b11af9d46b7e33e5644057d6f87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.1/ptts-0.10.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8071e0960c860428de1f8ac54e7d7e1d49c3298c490b8df61b992cf3a1b89f24"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.1/ptts-0.10.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0a03ede9b6e9759339fab4427e0f63b5d4b5a310a4d587491166583ef02df35"
    end
  end

  def install
    bin.install "ptts"
  end

  def caveats
    <<~EOS
      Intel/x86_64 downloads require an x86-64-v3 CPU (AVX2, FMA, F16C).
      Linux downloads require glibc 2.35 or later.
      ptts downloads the default model on first use; --model picks another. --lang is required.
    EOS
  end

  test do
    assert_equal "ptts 0.10.1\n", shell_output("#{bin}/ptts --version")
  end
end
