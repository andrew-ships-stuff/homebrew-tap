# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.19/caphe_v0.1.19_darwin_arm64.tar.gz"
      sha256 "0a18dcb49d956133922b0fe7dafeb7d69a50c91ce54ccd69626a41b4cc5fbaf9"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.19/caphe_v0.1.19_darwin_amd64.tar.gz"
      sha256 "57b2d9aa7161cc380d0991e4c51624fa0e8a7706aa4c36f6704f9ba8ffe91332"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.19/caphe_v0.1.19_linux_arm64.tar.gz"
      sha256 "47e929663ac75ce32dce8c2d81ef02bc81dd36d9b8526cf4644af825c7f8fbd5"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.19/caphe_v0.1.19_linux_amd64.tar.gz"
      sha256 "550444142e4bd2aa798032eb082d054043e72eb3e62288654f332ca7a318c571"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
