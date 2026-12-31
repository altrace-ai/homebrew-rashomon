# Written by scripts/publish-homebrew-formula.sh in altrace-ai/rashomon at each
# stable release. An edit made here is overwritten by the next one.
class Rashomon < Formula
  desc "Zero-network 10-lang blast-radius graph, AutoSteer & Zero-Day Harness X-Ray"
  homepage "https://github.com/altrace-ai/rashomon"
  version "2.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.2/rashomon_2.2.2_darwin_arm64.tar.gz"
      sha256 "dd3daac2a9be6577797dde1c5f69623ef4967d982f97f705b68f3908f0afca55"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.2/rashomon_2.2.2_darwin_amd64.tar.gz"
      sha256 "2f7e46327bcba05af5218a664334b4aebec597e51a4ccaca384c98bce1e70daf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.2/rashomon_2.2.2_linux_arm64.tar.gz"
      sha256 "c94808a20b49584b6dd32bdbd180b84f4a1c9b41bfc21a679fef5893b40f0d30"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.2.2/rashomon_2.2.2_linux_amd64.tar.gz"
      sha256 "b18440a62675f07996bab72417b79d83e48bc2997044e8ac431321841eb20325"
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
