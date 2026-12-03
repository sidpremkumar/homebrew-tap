class Cpass < Formula
  desc "Secrets as environment variables, synced through iCloud Drive"
  homepage "https://github.com/sidpremkumar/cpass"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sidpremkumar/cpass/releases/download/v0.1.0/cpass_0.1.0_darwin_arm64.tar.gz"
    sha256 "73ef991d2d8393b2c8b3da0a4016e76117aa1d55a9c70c0c9d2cee6e0880043c"
  end

  on_intel do
    url "https://github.com/sidpremkumar/cpass/releases/download/v0.1.0/cpass_0.1.0_darwin_amd64.tar.gz"
    sha256 "5932d67dce8d19ee95fcc47e551654e5bde487875158a576599ff432ffafca8c"
  end

  def install
    bin.install "cpass"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cpass version")
  end
end
