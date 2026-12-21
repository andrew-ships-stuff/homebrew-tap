# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.12/caphe_v0.1.12_darwin_arm64.tar.gz"
      sha256 "718caa4c3e13bcbd8b8a732d2e4fa6ec7f09b5e1edadab17c8c2264170430bcc"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.12/caphe_v0.1.12_darwin_amd64.tar.gz"
      sha256 "0b87ef08056fa4047920926735c64f4ea569ad3af9688f23b94a39b9cf8f5fff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.12/caphe_v0.1.12_linux_arm64.tar.gz"
      sha256 "80fb01a7102a4adbb8dfa3e798c69008af23021add11dbd9a43d5a53c365fd85"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.12/caphe_v0.1.12_linux_amd64.tar.gz"
      sha256 "4b292ee49656291a9bbea5d958cbc762e617379ee8264db21dabab2e967109be"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
