class Ptts < Formula
  desc "Generate speech locally with Phonon"
  homepage "https://github.com/gradium-ai/xn-ptts"
  version "0.8.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.0/ptts-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "2a17eb88fff18b7c76a064dda8044831e239777170928938901025d90ac5527c"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.0/ptts-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "03669f8cb657532debd4b676792b74e14e0a9006cfd8184dcf5bb72b7d865c18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.0/ptts-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c1d504f7bd6d58e346730da2202e38decdba1dcb5128069dd8cbbd8f21cc0015"
    end
    on_intel do
      url "https://github.com/gradium-ai/xn-ptts/releases/download/v0.8.0/ptts-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1738a28e3e9c2879de9de7df383d0a080e4f17b95b9eeb332dac5f01af7c209"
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
    assert_equal "ptts 0.8.0\n", shell_output("#{bin}/ptts --version")
  end
end
