# Written by scripts/publish-homebrew-formula.sh in altrace-ai/rashomon at each
# stable release. An edit made here is overwritten by the next one.
class Rashomon < Formula
  desc "Zero-network 9-lang blast-radius graph, AutoSteer & Zero-Day Harness X-Ray"
  homepage "https://github.com/altrace-ai/rashomon"
  version "2.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.0/rashomon_2.2.0_darwin_arm64.tar.gz"
      sha256 "84796bc080029ec3259a0fbd75117c91e0b19e69e134059ad354619e9707aa75"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.0/rashomon_2.2.0_darwin_amd64.tar.gz"
      sha256 "cb5f1fd0af54ff7bd0e494161653fa1b5f90a109aac93c3850b2950c107b8adc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.0/rashomon_2.2.0_linux_arm64.tar.gz"
      sha256 "aea73bd7a76aa261ba2ef763b7ebc2a583cd49c4bb94cbd7f4570fea5dc6d970"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.0/rashomon_2.2.0_linux_amd64.tar.gz"
      sha256 "deb5d5e2664b3d2c5311e32142dc10fc037b6e84c8ac4490b075fda0728e2dd1"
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
