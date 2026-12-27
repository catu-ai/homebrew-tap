class Easyharness < Formula
  desc "Thin, git-native harness CLI for human-steered, agent-executed work"
  homepage "https://github.com/catu-ai/easyharness"
  license "MIT"
  version "0.9.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/catu-ai/easyharness/releases/download/v0.9.0/easyharness_v0.9.0_darwin_arm64.zip"
      sha256 "1e504a7a83c7aaf1a21c97dfdae576189a34d69769a542ec77f0f5676401dbcb"
    else
      url "https://github.com/catu-ai/easyharness/releases/download/v0.9.0/easyharness_v0.9.0_darwin_amd64.zip"
      sha256 "38bcbd7ebf82594700789f3a3888a68684ba314dbf9ca9da80444a1a4db7e168"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/catu-ai/easyharness/releases/download/v0.9.0/easyharness_v0.9.0_linux_arm64.zip"
      sha256 "be04e4a5c372b837badea1c3aa72268220833cfb607bbe6800b2799d9f8a0402"
    else
      url "https://github.com/catu-ai/easyharness/releases/download/v0.9.0/easyharness_v0.9.0_linux_amd64.zip"
      sha256 "37addedd1da23c389178d5a7f8f27f43431b63d0d440fb35410ac5a4c0874d24"
    end
  end

  def install
    bin.install Dir["**/harness"].fetch(0) => "harness"
  end

  require "json"

  test do
    output = shell_output("#{bin}/harness --version")
    parsed = JSON.parse(output)
    assert_equal "v#{version}", parsed["version"]
    assert_equal "release", parsed["mode"]
  end
end
