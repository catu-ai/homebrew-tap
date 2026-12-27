class Easyharness < Formula
  desc "Thin, git-native harness CLI for human-steered, agent-executed work"
  homepage "https://github.com/catu-ai/easyharness"
  license "MIT"
  version "0.8.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/catu-ai/easyharness/releases/download/v0.8.0/easyharness_v0.8.0_darwin_arm64.zip"
      sha256 "508636d451341d1071e63d12250c78c72b6e62ab4e9d2fa25ae978fd1519463f"
    else
      url "https://github.com/catu-ai/easyharness/releases/download/v0.8.0/easyharness_v0.8.0_darwin_amd64.zip"
      sha256 "8352287e539a8da2fc60acd6d5fb5e10b38b3bfb537f409bd2d4436679566330"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/catu-ai/easyharness/releases/download/v0.8.0/easyharness_v0.8.0_linux_arm64.zip"
      sha256 "2502de2b9dc4792427573fafaccf575cf2af78aca830ac374d62135ff14ccb9f"
    else
      url "https://github.com/catu-ai/easyharness/releases/download/v0.8.0/easyharness_v0.8.0_linux_amd64.zip"
      sha256 "992b07eef47ea8ced5ad3767c84a794650e11450a6e9b31cc8ba67beae5acde0"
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
