class Ptts < Formula
  desc "Generate speech locally with Phonon"
  homepage "https://github.com/gradium-ai/xn-ptts"
  version "0.8.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.4/ptts-0.8.4-aarch64-apple-darwin.tar.gz"
      sha256 "429d5c89de2e5f51e6223066bc68a5a5ad11dc6fa8a935a83aff4cc1ad6ad2f8"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.4/ptts-0.8.4-x86_64-apple-darwin.tar.gz"
      sha256 "53d445ebd8051db74c0e8eec52cc314267fe1d0bc14c88a932caa50c69627c1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.4/ptts-0.8.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "14caf75459589a5c4787495846b8dcdd5e271553ac2783f6cf0cc4f0d3634fcd"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.4/ptts-0.8.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22194d3e5b682cfb1805c857fddcd7eaa6a345bfd84587c7516827c1ed98053d"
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
    assert_equal "ptts 0.8.4\n", shell_output("#{bin}/ptts --version")
  end
end
