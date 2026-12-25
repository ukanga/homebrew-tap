# Written by putio's release workflow; changes here are overwritten.
class Putio < Formula
  desc "Download put.io folders to this computer, on a schedule"
  homepage "https://github.com/ukanga/putio"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ukanga/putio/releases/download/v0.6.0/putio-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "33db2b5478824fa98f74964a81ac8bed154b61e323e30d337bbe93f50fe022cb"
    end
    on_intel do
      url "https://github.com/ukanga/putio/releases/download/v0.6.0/putio-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "ae4afd3d962466587b894d9501f6483389f171ba63633be110bea57fcbe06a96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ukanga/putio/releases/download/v0.6.0/putio-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e14edfbf24b883a217f26ccbbcdd729f729ebc78dc08f350036e57a0d20f308d"
    end
    on_intel do
      url "https://github.com/ukanga/putio/releases/download/v0.6.0/putio-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "732e9972d485efe7283118c1456a9de9e2e4a5d84042b02e58ae7785a558adb4"
    end
  end

  depends_on "rclone"

  def install
    bin.install "putio"
  end

  def caveats
    <<~EOS
      To choose put.io folders to download, and download them every hour:
        putio setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/putio --version")
  end
end
