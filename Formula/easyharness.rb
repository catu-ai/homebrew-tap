class Easyharness < Formula
  desc "Thin, git-native harness CLI for human-steered, agent-executed work"
  homepage "https://github.com/catu-ai/easyharness"
  license "MIT"
  version "0.6.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/catu-ai/easyharness/releases/download/v0.6.2/easyharness_v0.6.2_darwin_arm64.zip"
      sha256 "ef4ab07167bd49c487335dad3f8576be5d306d57629f40911ce9a31dae6bc0c6"
    else
      url "https://github.com/catu-ai/easyharness/releases/download/v0.6.2/easyharness_v0.6.2_darwin_amd64.zip"
      sha256 "7715f2308454066c2078879923dd2d1b67845a4b64e1075390abf60c4ee672f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/catu-ai/easyharness/releases/download/v0.6.2/easyharness_v0.6.2_linux_arm64.zip"
      sha256 "8dfe5c81395454982036ebafebb8b8525d740d022aafe80dd1f873b3d1e0c5b1"
    else
      url "https://github.com/catu-ai/easyharness/releases/download/v0.6.2/easyharness_v0.6.2_linux_amd64.zip"
      sha256 "791fdd7f5ba3f3cc272e438f748db70ef758ac68a7cfae8c349ea3806bdb1fe0"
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
