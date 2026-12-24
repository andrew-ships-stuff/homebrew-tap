# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.17/caphe_v0.1.17_darwin_arm64.tar.gz"
      sha256 "d9bc84954f268f3ef18d6e3dc5646c3a091cf330bd6873b02dae1508c075d95b"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.17/caphe_v0.1.17_darwin_amd64.tar.gz"
      sha256 "c4257019bda678e294160c24de28bbec6e8c6e42c71908b71c37ec2e4cc56cc8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.17/caphe_v0.1.17_linux_arm64.tar.gz"
      sha256 "0c7b72b2c0c91637275d0d27a76b205498e3ab7b03db2b566abda317cb80b0f9"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.17/caphe_v0.1.17_linux_amd64.tar.gz"
      sha256 "2e37278550129e2bb075afd21e2bd749e768c64adb7b848830a27343447b8b49"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
