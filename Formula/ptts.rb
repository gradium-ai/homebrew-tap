class Ptts < Formula
  desc "Generate speech locally with Phonon"
  homepage "https://github.com/gradium-ai/xn-ptts"
  version "0.8.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.3/ptts-0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "0dcff1ca369f909be9d68eaf0c8e70a38e4c7df0f5ce00e0b62e7269ddd2d623"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.3/ptts-0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "88ea77c35fd493909338592d8de5bb5f77bea0c049c0bfdfa52191b012afce0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.3/ptts-0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d593d2353733db785e10a229b8d2f04583857228a6c2a41a79cae92694181ae"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.3/ptts-0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b29e57660b739f811924f1ee0774716a092c6ec46856d92870b7e1842335f0b"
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
    assert_equal "ptts 0.8.3\n", shell_output("#{bin}/ptts --version")
  end
end
