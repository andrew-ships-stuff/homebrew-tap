# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.29/caphe_v0.1.29_darwin_arm64.tar.gz"
      sha256 "30af559323ce0b4db3a7fd36f704302aac09131a4728b2be2fea033007312bb7"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.29/caphe_v0.1.29_darwin_amd64.tar.gz"
      sha256 "5b75d9a32a32e80cdab81d26f8b989907c19549ce55a81b2c4e2adef12435cd7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.29/caphe_v0.1.29_linux_arm64.tar.gz"
      sha256 "17e09ade667e51b4d5751b9e30425089a152ef50f937b0775e9a89c8bb00aa2c"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.29/caphe_v0.1.29_linux_amd64.tar.gz"
      sha256 "b43200e13406abc8a985f61e77e32911b649aa81ef721bce35ec6d80dc8880c1"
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
