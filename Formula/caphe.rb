# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.30/caphe_v0.1.30_darwin_arm64.tar.gz"
      sha256 "51fe921853c4da59efd256fea0dd60e7ec95ba5973cd8390000ebe9447e10b37"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.30/caphe_v0.1.30_darwin_amd64.tar.gz"
      sha256 "1bc4ba3c52f5bee19edaa4927405b31cde08835c19c423504620033a9b54871f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.30/caphe_v0.1.30_linux_arm64.tar.gz"
      sha256 "9c6bdb1b574eef7076e27ffa805a3129a3bc9444d5c8c7d7b3a40fa2dc7248f1"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.30/caphe_v0.1.30_linux_amd64.tar.gz"
      sha256 "d60b984b3a0ac68ad328ba47b237b2d1c935c347ee754ad48bb626760428aa38"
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
