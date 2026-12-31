# Written by scripts/publish-homebrew-formula.sh in altrace-ai/rashomon at each
# stable release. An edit made here is overwritten by the next one.
class Rashomon < Formula
  desc "Zero-network 10-lang blast-radius graph, AutoSteer & Zero-Day Harness X-Ray"
  homepage "https://github.com/altrace-ai/rashomon"
  version "2.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.1/rashomon_2.2.1_darwin_arm64.tar.gz"
      sha256 "d6b459e4db06ad5894a53e44d0e04ca84b0b04ee630da19063c466bd77a1c16e"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.1/rashomon_2.2.1_darwin_amd64.tar.gz"
      sha256 "68070775511ef98973105631848b90a6c3f3f5877aa53f8965255114185eef5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.1/rashomon_2.2.1_linux_arm64.tar.gz"
      sha256 "825cf95da86d59f076969bbbd76e2c43df0b38595153ac57bf38a577323db823"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.1/rashomon_2.2.1_linux_amd64.tar.gz"
      sha256 "f206105510f70ce824f3badd2699abfa407a5e825eb786cde52f2f9e19b73a91"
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
