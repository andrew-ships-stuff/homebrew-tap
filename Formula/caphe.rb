# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.6/caphe_v0.1.6_darwin_arm64.tar.gz"
      sha256 "da0c7d2fb0f0655d87f202e1a17df3eeee260c03d36d4b97b9bd588e07119b3f"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.6/caphe_v0.1.6_darwin_amd64.tar.gz"
      sha256 "2d202ce046a134fb913383e45ce804b2f4d95012540f0e0befc752d50d0c817d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.6/caphe_v0.1.6_linux_arm64.tar.gz"
      sha256 "336292342a2b0347a38797a3988ffd7bca83f144968746c4c51e3b76a56fb212"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.6/caphe_v0.1.6_linux_amd64.tar.gz"
      sha256 "2547d4881ce0185da6a63d5799d466c87f4243ec4351c7d32794e295174067a3"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
