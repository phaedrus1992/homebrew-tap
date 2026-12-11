class Llmenv < Formula
  desc "Dynamic LLM environment manager — scope-based config for AI coding agents"
  homepage "https://phaedrus1992.github.io/llmenv/"
  license "MIT OR Apache-2.0"
  version "3.15.0"

  on_macos do
    on_arm do
      url "https://github.com/phaedrus1992/llmenv/releases/download/v3.15.0/llmenv-macos-aarch64"
      sha256 "b82a2a11c77cd7aff0c3387a63d07d860277f3e6cb35b458eee012483282fb85"
    end
    on_intel do
      url "https://github.com/phaedrus1992/llmenv/releases/download/v3.15.0/llmenv-macos-x86_64"
      sha256 "c5e890bc636a2949a7acbccbb3490fe2c7e182fb9ae180d1efa0fb261e0ce5ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phaedrus1992/llmenv/releases/download/v3.15.0/llmenv-linux-aarch64"
      sha256 "03de601640edcc7ba3a86eb6a1a1405311df322a4ab26ba3aae14b06221b0915"
    end
    on_intel do
      url "https://github.com/phaedrus1992/llmenv/releases/download/v3.15.0/llmenv-linux-x86_64"
      sha256 "b3391ba5249ce6ce9ea5d07ee4cc4eb9c13109d6d11a877541378a4e6e0c2259"
    end
  end

  def install
    bin.install Dir["llmenv-*"].first => "llmenv"
  end

  test do
    system bin/"llmenv", "--version"
  end
end
