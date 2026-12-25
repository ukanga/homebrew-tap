# Written by putio's release workflow; changes here are overwritten.
class Putio < Formula
  desc "Download put.io folders to this computer, on a schedule"
  homepage "https://github.com/ukanga/putio"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ukanga/putio/releases/download/v0.6.1/putio-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "54d44b6099d6f2e947c9bbd1042ee60c003577881dd47fe966a8a10103ace0ea"
    end
    on_intel do
      url "https://github.com/ukanga/putio/releases/download/v0.6.1/putio-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "4d1698ffcf5aa850f6347f2d003e624fd01a7d81b5efb27245de6d542fb9a7f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ukanga/putio/releases/download/v0.6.1/putio-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b41618125418d87242b61e8554dd82dd9ddd9e59b5f43b78a0b414bb9d092d94"
    end
    on_intel do
      url "https://github.com/ukanga/putio/releases/download/v0.6.1/putio-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6d6ae8ef5b61b53ffb69ddd305c4efd36f2068a703193c93df0583ece6f08b4f"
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
