# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.5/caphe_v0.1.5_darwin_arm64.tar.gz"
      sha256 "d2e8516556e0022dc386ec5915d89bc0dac111443c9b26c2938dbb0ab153c585"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.5/caphe_v0.1.5_darwin_amd64.tar.gz"
      sha256 "b64cb7ba97e0242baac8ca3e3037256e3a6b23bb15136361cbab178597e590a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.5/caphe_v0.1.5_linux_arm64.tar.gz"
      sha256 "6beba781ffb583d2a54b0467f86bdc756aba56aac431d6e77af542e92dd1fece"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.5/caphe_v0.1.5_linux_amd64.tar.gz"
      sha256 "a7b2de3e2161c47ff8e8407b26214382d099101972419602f7ab371bd099003b"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
