# Written by putio's release workflow; changes here are overwritten.
class Putio < Formula
  desc "Download put.io folders to this computer, on a schedule"
  homepage "https://github.com/ukanga/putio"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ukanga/putio/releases/download/v0.7.1/putio-v0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "db081860ec3716cfbf99eda6be620055b2e0576be19c39a17c87f221a0d54028"
    end
    on_intel do
      url "https://github.com/ukanga/putio/releases/download/v0.7.1/putio-v0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "56e203e7c274e88dca89f3efe91580ec5dad137744920118a3ccb0ec5f67b56a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ukanga/putio/releases/download/v0.7.1/putio-v0.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e326d8b235e814f0beb1335fde616213049fc0b94bb048f2d4c8ddb49c8e8d00"
    end
    on_intel do
      url "https://github.com/ukanga/putio/releases/download/v0.7.1/putio-v0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52427d2bcd074c44ecfd9217872d0d721079bf6e3c668a860b09c5effd38c46a"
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
