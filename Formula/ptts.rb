class Ptts < Formula
  desc "Generate speech locally with Phonon"
  homepage "https://github.com/gradium-ai/xn-ptts"
  version "0.8.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.5/ptts-0.8.5-aarch64-apple-darwin.tar.gz"
      sha256 "8ea8afcbe3cb4495cf27f70605241796423a789714773a8144746e44f8f76856"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.5/ptts-0.8.5-x86_64-apple-darwin.tar.gz"
      sha256 "1baa522f0448644a459932716db93264f5d8f136a21f171a26ad936994291069"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.5/ptts-0.8.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "250172c27df2c0bf877fadf8798f556df10a59d9203f519ba3d1b8ada5efacc3"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.5/ptts-0.8.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1f4ca5c5f06254ee86f8b890bb6c47e4d986e68ccc55cd1b077de0242d61e73"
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
    assert_equal "ptts 0.8.5\n", shell_output("#{bin}/ptts --version")
  end
end
