# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.10/caphe_v0.1.10_darwin_arm64.tar.gz"
      sha256 "9be1e2918a6efda0dd2485ab25a5da5aa6adcac22a8bc56227abaae84fd6d7e4"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.10/caphe_v0.1.10_darwin_amd64.tar.gz"
      sha256 "73968f5cf1f96ed54ea302952b67e74b988127194e4ff8eb4566b08e2d6e9d81"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.10/caphe_v0.1.10_linux_arm64.tar.gz"
      sha256 "d2161bfce6144ec4a9cc3ae308d67ac6534bc459c7b523a182add397e683db82"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.10/caphe_v0.1.10_linux_amd64.tar.gz"
      sha256 "f440756c116edcdf53a40f809e8ddf15bbbac4216edcf97c898316adde79f3a6"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
