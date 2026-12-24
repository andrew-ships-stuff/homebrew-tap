# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.16/caphe_v0.1.16_darwin_arm64.tar.gz"
      sha256 "b29e297807d4cb14325f3f126f5461e855061c8a163de4c1da87d81aeae49674"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.16/caphe_v0.1.16_darwin_amd64.tar.gz"
      sha256 "c2a66ed4e43cdb7b35c648660db16be01d99ab47b2c167900fb28d6e155e9cb7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.16/caphe_v0.1.16_linux_arm64.tar.gz"
      sha256 "c9dc709cbea2942e32b9983fd6bcf019da2d0c52bf8f212f10315a70edf73659"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.16/caphe_v0.1.16_linux_amd64.tar.gz"
      sha256 "2cd706fa77234b9d442eab2e928b032293ea214ef10d85545c3b777c566bf116"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
