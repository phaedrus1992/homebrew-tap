class Llmenv < Formula
  desc "Dynamic LLM environment manager — scope-based config for AI coding agents"
  homepage "https://phaedrus1992.github.io/llmenv/"
  license "MIT OR Apache-2.0"
  version "3.14.1"

  on_macos do
    on_arm do
      url "https://github.com/phaedrus1992/llmenv/releases/download/v3.14.1/llmenv-macos-aarch64"
      sha256 "fa1277050940ecca882b7fa1006b4b9dbe71c57bff1568547d432ea610821dc7"
    end
    on_intel do
      url "https://github.com/phaedrus1992/llmenv/releases/download/v3.14.1/llmenv-macos-x86_64"
      sha256 "d03676266e768d0a9655660173923401ee8a2f892af262e0f6fdaea3f6058196"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phaedrus1992/llmenv/releases/download/v3.14.1/llmenv-linux-aarch64"
      sha256 "9c88b48a2a57f41726aa2e36cf5d2d63d41faae5fc44c8b97ef544a92daac895"
    end
    on_intel do
      url "https://github.com/phaedrus1992/llmenv/releases/download/v3.14.1/llmenv-linux-x86_64"
      sha256 "31b48f0bc7f14b9e8b17ce803c11d43cff4f5be686e66dca46bfdfed4b76eda6"
    end
  end

  def install
    bin.install Dir["llmenv-*"].first => "llmenv"
  end

  test do
    system bin/"llmenv", "--version"
  end
end
