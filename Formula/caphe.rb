# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.31"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.31/caphe_v0.1.31_darwin_arm64.tar.gz"
      sha256 "79fa51719a6323e08e9fe2312ba75894808a1739e4fc7a7a1ae1e283e0a2b12e"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.31/caphe_v0.1.31_darwin_amd64.tar.gz"
      sha256 "ea3dd17774979966f48e7b359ef61f6272df16ad316f97a72723f70186803c2a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.31/caphe_v0.1.31_linux_arm64.tar.gz"
      sha256 "4608547cc7a12c3dfa40950acd8511924f5e49db20e5383adca68c3a7a183a5f"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.31/caphe_v0.1.31_linux_amd64.tar.gz"
      sha256 "d83e232f3026e4f9e9c56179035704b51722a3457f008cbb8aeba1d67c96d24a"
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
