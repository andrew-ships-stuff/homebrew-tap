# typed: strict
# frozen_string_literal: true

# Caphe is a CPU-native compiled security workflow engine.
class Caphe < Formula
  desc "CPU-native compiled security workflow engine"
  homepage "https://github.com/andrew-ships-stuff/caphe"
  version "0.1.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.20/caphe_v0.1.20_darwin_arm64.tar.gz"
      sha256 "7a8c084088bc36e909b33015ce82a43a3321c1864d3849246a207a88bc85b8d2"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.20/caphe_v0.1.20_darwin_amd64.tar.gz"
      sha256 "f65e7f77d9a5d8d2149047523133920aafe8001bd5e93510bc34e7dfc6b1f20f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.20/caphe_v0.1.20_linux_arm64.tar.gz"
      sha256 "93fc44a8ea0d750304b8e081b521eb514612d3cb9f478ac4f96eaf2f1f14008b"
    else
      url "https://github.com/andrew-ships-stuff/caphe/releases/download/v0.1.20/caphe_v0.1.20_linux_amd64.tar.gz"
      sha256 "2b528fa038827dd3a6e25b96a49e99f1fcea6350bc64f5e3b4d3e3a6a3f5f33f"
    end
  end

  def install
    bin.install "caphe"
  end

  test do
    assert_match "compilerVersion", shell_output("#{bin}/caphe version")
  end
end
