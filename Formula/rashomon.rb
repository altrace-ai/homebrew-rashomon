# Written by scripts/publish-homebrew-formula.sh in altrace-ai/rashomon at each
# stable release. An edit made here is overwritten by the next one.
class Rashomon < Formula
  desc "Zero-network 9-lang blast-radius graph, AutoSteer & Zero-Day Harness X-Ray"
  homepage "https://github.com/altrace-ai/rashomon"
  version "2.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.1.1/rashomon_2.1.1_darwin_arm64.tar.gz"
      sha256 "8177587f944f215234c2c223026099c0b9d5f504021e076d997725cdae5e47d0"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.1.1/rashomon_2.1.1_darwin_amd64.tar.gz"
      sha256 "dca019c85e8bb0a4cb8bf28654c3cab4a54ba76ebc6a2dee5919f77d116ed25b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.1.1/rashomon_2.1.1_linux_arm64.tar.gz"
      sha256 "34cca3919728e589c6b48087ac838584739bdfeacaada3c2d3e2177b162b7be6"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.1.1/rashomon_2.1.1_linux_amd64.tar.gz"
      sha256 "a8db35cdb1a04f65b50d24cf63bdb32e746c7e9b177f6071c5eef529f74dca6f"
    end
  end

  def install
    bin.install "rashomon"
    bin.install "pgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rashomon --version")
    assert_match "pgraph sync", shell_output("#{bin}/pgraph -h 2>&1")
  end
end
