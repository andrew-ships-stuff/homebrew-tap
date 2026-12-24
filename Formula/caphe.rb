# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.18/caphe_v0.1.18_darwin_arm64.tar.gz"
      sha256 "f9f58827ffad3e99c4430b4ec15ea1b003859a1c229e4833ab1b2e20627fdd92"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.18/caphe_v0.1.18_darwin_amd64.tar.gz"
      sha256 "5b105897a1cc87d81963184d038bf5af626fe81b58ac0620f7d9f69c889fd45c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.18/caphe_v0.1.18_linux_arm64.tar.gz"
      sha256 "5743599a3eee414b4c9003634747a01a48f2383505097b245b8c4589e870b704"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.18/caphe_v0.1.18_linux_amd64.tar.gz"
      sha256 "1be8ad73f274c1d921e9d7e27a285f8687cdd11dd812777e9159e012dd46ec2d"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
