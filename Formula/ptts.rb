class Ptts < Formula
  desc "Generate speech locally with Phonon"
  homepage "https://github.com/gradium-ai/xn-ptts"
  version "0.10.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.0/ptts-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "1148fc9e5d3f914b84d3e54fe4dc434c02a4810b1a165a4769d4e8a5fcb23e2c"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.0/ptts-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "e21ff875b7590e017e1e26757c6d162884f065f17e025ce2874563190815340f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.0/ptts-0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "77fc12f1fcd45afd4ebc73bc2b7e314d66b1df961bd09313c24681bfd9861081"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.10.0/ptts-0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71bde07804987b3a2fb55eac0228c5c16658e275e43b8d7d258a139d8c8078b1"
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
    assert_equal "ptts 0.10.0\n", shell_output("#{bin}/ptts --version")
  end
end
