class Noema < Formula
  desc "The intentional memory layer for your AI agents"
  homepage "https://github.com/Fail-Safe/Noema"
  version "0.24.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Fail-Safe/Noema/releases/download/v0.24.3/noema_0.24.3_darwin_arm64.tar.gz"
      sha256 "321413202117984536efc210aca8bc6acdff901e7886a531a54288b7d416bf0a"
    else
      url "https://github.com/Fail-Safe/Noema/releases/download/v0.24.3/noema_0.24.3_darwin_amd64.tar.gz"
      sha256 "c89bce03544974ab1617e8c5478f570ef3618446e3bcac8613256d6005156261"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Fail-Safe/Noema/releases/download/v0.24.3/noema_0.24.3_linux_arm64.tar.gz"
      sha256 "42230792a360d684c13a654efe37dbf0401b5eaf194ec1e5932b30aa68abaa33"
    else
      url "https://github.com/Fail-Safe/Noema/releases/download/v0.24.3/noema_0.24.3_linux_amd64.tar.gz"
      sha256 "b333c0d37c692857ecd4ef0a35391baf62317459bd9b4faf6df01a140b6a88fd"
    end
  end

  def install
    bin.install "noema"
  end

  test do
    system "#{bin}/noema", "version"
  end
end
