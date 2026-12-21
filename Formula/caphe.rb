# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.7/caphe_v0.1.7_darwin_arm64.tar.gz"
      sha256 "d6bed04c0c2c0b566a6549375680d7c90aba4d80a893d50fdbc98e1bd68724f7"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.7/caphe_v0.1.7_darwin_amd64.tar.gz"
      sha256 "d4377a2ee428bd014414b6304adf96f75a6cc6563ed6b0dc383e424fa89926c3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.7/caphe_v0.1.7_linux_arm64.tar.gz"
      sha256 "cf13f8b3391e9ec06fb4f460b3b11350624ebae8b17eb5384300814ab5b95f5e"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.7/caphe_v0.1.7_linux_amd64.tar.gz"
      sha256 "9d0f3950eb3d14bcfbeeeb97bf98559b5c3337616f963af8cdeeb67215f814e2"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
