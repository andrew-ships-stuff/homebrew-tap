# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.33"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.33/caphe_v0.1.33_darwin_arm64.tar.gz"
      sha256 "0331a8b1391cc6857e807bdc8b2984e353d386a40406a0a14ea1d3c59580ae37"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.33/caphe_v0.1.33_darwin_amd64.tar.gz"
      sha256 "239ea12b9ca89c6d9a284dda201e34c6c15536ee9f4029b10ff132e8a0a3b837"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.33/caphe_v0.1.33_linux_arm64.tar.gz"
      sha256 "3feaf06960b02f6b44216d4ae26283e4b50e9336e6f7111f54f80a3a87e4ceb0"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.33/caphe_v0.1.33_linux_amd64.tar.gz"
      sha256 "ff06c1b4e229261bfe96015bac5f7a3b219ff733cfc027659a3444b412cf98ba"
    end
  end

  def install
    bin.install "caphe"
    libexec.install "install-tools.sh"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
