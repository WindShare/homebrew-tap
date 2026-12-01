class Wind < Formula
  desc "End-to-end encrypted instant file and folder sharing CLI"
  homepage "https://github.com/WindShare/windshare"
  version "0.1.8"
  license "AGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/WindShare/windshare/releases/download/v0.1.8/windshare-v0.1.8-darwin-arm64.tar.gz"
      sha256 "fef7febb325882547088e52fbb1762cd57002e6d57f04bebd6fe0c35083ed3a5"
    else
      url "https://github.com/WindShare/windshare/releases/download/v0.1.8/windshare-v0.1.8-darwin-amd64.tar.gz"
      sha256 "23adc724aa1106f9868e68be2c4130a2ff0eba583ac0d1f18c22631282b93c96"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/WindShare/windshare/releases/download/v0.1.8/windshare-v0.1.8-linux-arm64.tar.gz"
      sha256 "254e7ec2c86bd7b7bf5e12679bb82f50d3df9ec4d2403b98796def9b1d0321ed"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/WindShare/windshare/releases/download/v0.1.8/windshare-v0.1.8-linux-amd64.tar.gz"
      sha256 "9bc1a8a80ba71db6b6c8f846de600887332968a883a0290c5931cede64d66f54"
    end
  end

  def install
    bin.install "wind"
  end

  test do
    assert_match "wind v#{version} (", shell_output("#{bin}/wind --version")
    assert_match "Usage:", shell_output("#{bin}/wind --help 2>&1")
  end
end
