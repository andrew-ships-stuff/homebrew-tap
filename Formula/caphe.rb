# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.34"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.34/caphe_v0.1.34_darwin_arm64.tar.gz"
      sha256 "d0642cabf662f705f5d2fc404e656621bf182f6f8b7e4af08c60f73c8011e70c"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.34/caphe_v0.1.34_darwin_amd64.tar.gz"
      sha256 "e2627be3943f27a2cb9a4894d942bad84734239853d06592c2882da3d397fc92"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.34/caphe_v0.1.34_linux_arm64.tar.gz"
      sha256 "7cb9aa78780343b09f5ff92c4f4a9d4c7c877863094a27e7e52f771636ad9cf8"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.34/caphe_v0.1.34_linux_amd64.tar.gz"
      sha256 "4b3d7e10ce778a4dea0a2d47e662a7a97874c8c14ab361aa886120b59e61f75f"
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
