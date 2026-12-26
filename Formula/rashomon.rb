# Written by scripts/publish-homebrew-formula.sh in altrace-ai/rashomon at each
# stable release. An edit made here is overwritten by the next one.
class Rashomon < Formula
  desc "Records what a coding agent ran and checks its claims against the record"
  homepage "https://github.com/altrace-ai/rashomon"
  version "1.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v1.3.0/rashomon_1.3.0_darwin_arm64.tar.gz"
      sha256 "55310cef9dfa78b718dec1122b9642824d7ff1b6662ef8bd5da13c142ff796c6"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v1.3.0/rashomon_1.3.0_darwin_amd64.tar.gz"
      sha256 "b50c14c1abdeffa0496c40bbd49fb5a77c747d6b102488dab0403885b9f27599"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v1.3.0/rashomon_1.3.0_linux_arm64.tar.gz"
      sha256 "4d561f9fc1ff60c9b6f31dc1b553cec7007d36bb6caba25dca1c033067af649d"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v1.3.0/rashomon_1.3.0_linux_amd64.tar.gz"
      sha256 "120d4a9863ee18b4c8e2437c4029143bddb58bf00ca159139896e164c216c466"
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
