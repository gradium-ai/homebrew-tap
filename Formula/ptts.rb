class Ptts < Formula
  desc "Generate speech locally with Phonon"
  homepage "https://github.com/gradium-ai/xn-ptts"
  version "0.8.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.2/ptts-0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "eb6646628442881811203ce12cdbd5069aa8ea52fb9806f1adea89e58befc42b"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.2/ptts-0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "d5cc48c8c5dcf916b654db118513bae5f865bef0f77a9a94f625d99f8206dcc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.2/ptts-0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32e560fa15229e754c452c52b924dd82b4c0b7ab51c106611e23e25a223761a0"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.2/ptts-0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d1bcbfbd187abb084eec15dde5709126194a6eb9a04f7e19a783cbfeb52a273"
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
    assert_equal "ptts 0.8.2\n", shell_output("#{bin}/ptts --version")
  end
end
