# Written by putio's release workflow; changes here are overwritten.
class Putio < Formula
  desc "Download put.io folders to this computer, on a schedule"
  homepage "https://github.com/ukanga/putio"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ukanga/putio/releases/download/v0.7.2/putio-v0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "96ca7ce0db5ba854da4c973cda8f7e399a9168f563c9d056bb0a9cccddabf471"
    end
    on_intel do
      url "https://github.com/ukanga/putio/releases/download/v0.7.2/putio-v0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "bb790c96c065bfd091a9caa91dcdea3a49b1df957a468a64cacb595ac977563b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ukanga/putio/releases/download/v0.7.2/putio-v0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f50d3a7b55f336c8f5c4f373a8685d71d23250e16b4630aa6473c7f59f33dde2"
    end
    on_intel do
      url "https://github.com/ukanga/putio/releases/download/v0.7.2/putio-v0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "695fc76ad430d634deb60944403166fe35677b7f7e59248db25d437fd2bf37c4"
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
