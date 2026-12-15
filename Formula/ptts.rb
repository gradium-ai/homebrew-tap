class Ptts < Formula
  desc "Generate speech locally with Phonon"
  homepage "https://github.com/gradium-ai/xn-ptts"
  version "0.9.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.9.0/ptts-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "18acf6351ddee4c8aa91459a2844319276b2c619c1cd35cbd647920f0d34b01a"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.9.0/ptts-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "ecc81d6f3a5b5ef2427a2ddf7a3e08a2dc652944f07740fea9f6138578bd6d07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.9.0/ptts-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b463a12780c40ca01636352bf76caa5dd9fb0e461a3d048ff3e5451ee4c1cd39"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.9.0/ptts-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "29ef8439d772bc67420f51279647fa6491bab4abac8c1e68de61a09b498bfdec"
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
    assert_equal "ptts 0.9.0\n", shell_output("#{bin}/ptts --version")
  end
end
