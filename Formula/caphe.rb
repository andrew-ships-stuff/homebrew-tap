# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.13/caphe_v0.1.13_darwin_arm64.tar.gz"
      sha256 "8f1c8657dcd6390ef166cd09400199159fdbab40f0fca94d6827c5afb365730a"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.13/caphe_v0.1.13_darwin_amd64.tar.gz"
      sha256 "94c3f59b33c4c5694f141e2a52191fc80a7731d039dd2c7b8d7451bf0dc86f16"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.13/caphe_v0.1.13_linux_arm64.tar.gz"
      sha256 "07a60e6b21a15fdb12049b10e580a29740e40e3e20e1fd83a6e468b357fa2387"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.13/caphe_v0.1.13_linux_amd64.tar.gz"
      sha256 "b43abac6c5ac8e7d4c5b3ff3314a32196509b2e523ebc4e4e98ae100fb1be713"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
