# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.9/caphe_v0.1.9_darwin_arm64.tar.gz"
      sha256 "c3356550a34c89bff5f280c82656db2d666b1a4e8c970005dcb2e16a2d90c501"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.9/caphe_v0.1.9_darwin_amd64.tar.gz"
      sha256 "dff485f3524faa1cf7b75f3066d8a4426b8a12aefd5f6403e1e2f5b13586277f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.9/caphe_v0.1.9_linux_arm64.tar.gz"
      sha256 "8763088486dcc7cd07e160ecb2506af7f9e9c2d465c9353a166eedca7135c551"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.9/caphe_v0.1.9_linux_amd64.tar.gz"
      sha256 "1e71292e0813aa37ea59cc154613dde189c663e700afbe5d5ec0af4d73333b4c"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
