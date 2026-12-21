# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.11/caphe_v0.1.11_darwin_arm64.tar.gz"
      sha256 "116589c0d9564cac36703bdcd52dc24b91ea37c7597b9072e13470b48f381f1b"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.11/caphe_v0.1.11_darwin_amd64.tar.gz"
      sha256 "f95daf6311f52b33ac120e1b058c9d5ab9b496707c5408185ef267864e2e5823"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.11/caphe_v0.1.11_linux_arm64.tar.gz"
      sha256 "db2eb65e18a4ae7fe79d0527a730d357093a67feedd41924da82748d3c38aa83"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.11/caphe_v0.1.11_linux_amd64.tar.gz"
      sha256 "fa745ac1c0398afba56cc34e1e3c76ac41868695a09bd9d6609f9f21f6fa8af7"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
