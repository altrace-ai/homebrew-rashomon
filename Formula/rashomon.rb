# Written by scripts/publish-homebrew-formula.sh in altrace-ai/rashomon at each
# stable release. An edit made here is overwritten by the next one.
class Rashomon < Formula
  desc "Records what a coding agent ran and checks its claims against the record"
  homepage "https://github.com/altrace-ai/rashomon"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.0.0/rashomon_2.0.0_darwin_arm64.tar.gz"
      sha256 "5438479b6e3fbaef2dd492f56efd8d0c792b9811ee4dc248456e5902ad5f139d"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.0.0/rashomon_2.0.0_darwin_amd64.tar.gz"
      sha256 "333465fccda08b3c452ea445fd90b7f5539c2b5704e5cf7ba042798bad5a4946"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.0.0/rashomon_2.0.0_linux_arm64.tar.gz"
      sha256 "ae4bcef369c3ace4e72df4b83faef424a7e3ea60932eecd0dcf1d84a421e8621"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.0.0/rashomon_2.0.0_linux_amd64.tar.gz"
      sha256 "2532cb5b88b3673826aae7f506f9022ab744d8931851c6e9aead24880e1e4970"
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
