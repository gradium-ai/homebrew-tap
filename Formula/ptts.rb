class Ptts < Formula
  desc "Generate speech locally with Phonon"
  homepage "https://github.com/gradium-ai/xn-ptts"
  version "0.8.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.1/ptts-0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "7cfd86abbbc3cdf18499a087fe35d088b03a29ef84bd3fc8849732ec19d38bb9"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.1/ptts-0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "2a7fee997a4745a6d711dcd0979480ae3023a4cd6baf17a9d77adae522a3c192"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.1/ptts-0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be761cd75cd8cacd59e4582a2740354f893e07e9519e7c9a3e3b073a7c928a97"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.1/ptts-0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36859561cd7dc65db5f7f3f577e6df5fdd0e11dabbce966f3842fc4b9c5354a6"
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
    assert_equal "ptts 0.8.1\n", shell_output("#{bin}/ptts --version")
  end
end
