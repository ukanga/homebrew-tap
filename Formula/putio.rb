# Written by putio's release workflow; changes here are overwritten.
class Putio < Formula
  desc "Download put.io folders to this computer, on a schedule"
  homepage "https://github.com/ukanga/putio"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ukanga/putio/releases/download/v0.7.0/putio-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "f0cd64bfd50767de03f48752d822e488bbbf93cd98b5b6fd13dbf7e41bda4e16"
    end
    on_intel do
      url "https://github.com/ukanga/putio/releases/download/v0.7.0/putio-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "67c0108bc21292a9db9d7d63536ce11a2f7725697826ff827cd4fc69a4e3689f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ukanga/putio/releases/download/v0.7.0/putio-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1101fb391b71f371c3a2ec81c3bf01019e0afa6918e73a0994d39b4d15ae8ff7"
    end
    on_intel do
      url "https://github.com/ukanga/putio/releases/download/v0.7.0/putio-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62775724c25f7df9051c1b4f31bec1b29385ff400c7d73623a014bfb148f2cea"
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
