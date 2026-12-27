# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.32"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.32/caphe_v0.1.32_darwin_arm64.tar.gz"
      sha256 "55ecc8af8604025c71443785fa3f11e1b4bcda68dc53c514d2b5b930eb48adb8"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.32/caphe_v0.1.32_darwin_amd64.tar.gz"
      sha256 "243a4b1926e080ab023f9b2a08de0a9f46ca78d5f34c8a3952c985f80a33b000"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.32/caphe_v0.1.32_linux_arm64.tar.gz"
      sha256 "5c49dbd53e8d4b070a26b9b371788c2eac37db714c389176591283874ea8b9b2"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.32/caphe_v0.1.32_linux_amd64.tar.gz"
      sha256 "162ac9764eecc743609d2ae0ba46d9195d1acd235dcf2201cd182109bc82a54a"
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
