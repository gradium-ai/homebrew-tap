class Ptts < Formula
  desc "Generate speech locally with Phonon"
  homepage "https://github.com/gradium-ai/xn-ptts"
  version "0.10.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.2/ptts-0.10.2-aarch64-apple-darwin.tar.gz"
      sha256 "3211bcb6ab0b8774326c10fe2b0e6e0fe3f745962820e1d436bf93d25d48f05e"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.2/ptts-0.10.2-x86_64-apple-darwin.tar.gz"
      sha256 "d94686374cd8d6c4eb3e1d6b11a0191c8b6bf2e512982b5fc10fc78c4e35f43f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.2/ptts-0.10.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "66bc1fac939d28f3be964e94c727225a7b64a2066f310636ba0689c8e1e6b296"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.2/ptts-0.10.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "67bc2a03870a1b5df3d5f168e7b33c4ac9cce5a5d2f5587c52f0a5340497ae99"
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
    assert_equal "ptts 0.10.2\n", shell_output("#{bin}/ptts --version")
  end
end
