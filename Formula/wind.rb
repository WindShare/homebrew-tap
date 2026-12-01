class Wind < Formula
  desc "End-to-end encrypted instant file and folder sharing CLI"
  homepage "https://github.com/WindShare/windshare"
  version "0.1.9"
  license "AGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/WindShare/windshare/releases/download/v0.1.9/windshare-v0.1.9-darwin-arm64.tar.gz"
      sha256 "153e2127326712863ea63fb8c62b78dfb29675f85a8d80fe32e4341b6bf22f4c"
    else
      url "https://github.com/WindShare/windshare/releases/download/v0.1.9/windshare-v0.1.9-darwin-amd64.tar.gz"
      sha256 "d60fee9517f4c605bfe45c384f70aabccc6509524a70e55b6ce3cd64e3947ce1"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/WindShare/windshare/releases/download/v0.1.9/windshare-v0.1.9-linux-arm64.tar.gz"
      sha256 "5aa3ef06a2fda70b7e708a051d4d0f1245e5f33c221d851a9116d1c09265ba7c"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/WindShare/windshare/releases/download/v0.1.9/windshare-v0.1.9-linux-amd64.tar.gz"
      sha256 "d9945ccdb834fe52f53a98032cb376033a0f50f51964a353ea26a2c39b7d38e0"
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
