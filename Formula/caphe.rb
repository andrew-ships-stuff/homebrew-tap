# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.15/caphe_v0.1.15_darwin_arm64.tar.gz"
      sha256 "71c8b2e02a5b0f15aaaab76e14fad60310b4da693092853f2ea76f090bf4e3d1"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.15/caphe_v0.1.15_darwin_amd64.tar.gz"
      sha256 "5e2b682db90a9fdda3c88ef503ba6f0984be1382a6a10cde18d98bde8a8580d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.15/caphe_v0.1.15_linux_arm64.tar.gz"
      sha256 "4946aac738769849a0c3977c9cb07e3ed0eb0e67891d46f69459720b51f6dc80"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.15/caphe_v0.1.15_linux_amd64.tar.gz"
      sha256 "07301f76387fa0ed0bac9a87b84093f468325e7808410f34271cfb38679393d1"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
