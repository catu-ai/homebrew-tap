class Easyharness < Formula
  desc "Thin, git-native harness CLI for human-steered, agent-executed work"
  homepage "https://github.com/catu-ai/easyharness"
  license "MIT"
  version "0.7.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/catu-ai/easyharness/releases/download/v0.7.0/easyharness_v0.7.0_darwin_arm64.zip"
      sha256 "3f55821a816a238fd4be41b04264828fc2356aa8d6338de260d9633212a69d1e"
    else
      url "https://github.com/catu-ai/easyharness/releases/download/v0.7.0/easyharness_v0.7.0_darwin_amd64.zip"
      sha256 "3859369fd3433f7946e22f9e197f17d4ee29fe5de2f946d8589ba921ff0b7955"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/catu-ai/easyharness/releases/download/v0.7.0/easyharness_v0.7.0_linux_arm64.zip"
      sha256 "ad8984b6f38a819e585b55630bce2b43d875acbe781be0269c8d64383023972f"
    else
      url "https://github.com/catu-ai/easyharness/releases/download/v0.7.0/easyharness_v0.7.0_linux_amd64.zip"
      sha256 "784ca96f7aabe72dd8587e4bc4b236dc743aef34c4fe86b53b1bffb5b5e4f3d8"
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
