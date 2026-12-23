# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.14/caphe_v0.1.14_darwin_arm64.tar.gz"
      sha256 "cb232f788eb3bf004cbd0f777724508c95666116d641c606de11aa142d92313e"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.14/caphe_v0.1.14_darwin_amd64.tar.gz"
      sha256 "b693092046514e3bdfc51502266fe8821f5cafd6d14fb9800cb4d0d3dcbfea63"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.14/caphe_v0.1.14_linux_arm64.tar.gz"
      sha256 "1db80bc7d2944622edc74d19b775f124b2b666a5ff37ee22e9563cde348b84fd"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.14/caphe_v0.1.14_linux_amd64.tar.gz"
      sha256 "d971e5d471063a22601363ef6ab493e35ada38e03933b5a055947ec1db2915bb"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
