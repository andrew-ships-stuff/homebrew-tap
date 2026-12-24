# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.21/caphe_v0.1.21_darwin_arm64.tar.gz"
      sha256 "51cb3420d7a500cd198f1e4ba3b564f18283fcd74cfe86d29b5162178f1fbb64"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.21/caphe_v0.1.21_darwin_amd64.tar.gz"
      sha256 "a7ac275265682c1b2d9df9a236b3515b269c439496e2a0060cd65b99c374643f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.21/caphe_v0.1.21_linux_arm64.tar.gz"
      sha256 "7d6b782104046acd30887373bba64d4ce3bd76b7b45da1a5007e1ce1d026b0ef"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.21/caphe_v0.1.21_linux_amd64.tar.gz"
      sha256 "7064d996862c34d9d05184c348685ba06fe271700b8aa6d0440208052a4c0858"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
