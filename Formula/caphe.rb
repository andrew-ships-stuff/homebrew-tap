# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.8/caphe_v0.1.8_darwin_arm64.tar.gz"
      sha256 "4147f57c3bcafb608c1e2775dd51106ac0bd13fc40bfa4291acff5b5b1624347"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.8/caphe_v0.1.8_darwin_amd64.tar.gz"
      sha256 "92bcf0438bf9e332d94ea340d1a8b12b4acfcef593a5df5cc096bd4fbace402c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.8/caphe_v0.1.8_linux_arm64.tar.gz"
      sha256 "1a669bb617ef9855f5edd7fd0a73f545f6b201ef719f4c1311dae2e899b1532e"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.8/caphe_v0.1.8_linux_amd64.tar.gz"
      sha256 "d7e29a5722cd67931b885f0ef8849854786b49a1278135c0fba53300a93b146e"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
