cask "noema" do
  version "0.24.3"
  arch arm: "arm64", intel: "amd64"
  sha256 arm: "321413202117984536efc210aca8bc6acdff901e7886a531a54288b7d416bf0a", intel: "c89bce03544974ab1617e8c5478f570ef3618446e3bcac8613256d6005156261"
  url "https://github.com/Fail-Safe/Noema/releases/download/v0.24.3/noema_0.24.3_darwin_#{arch}.tar.gz"
  name "Noema"
  desc "The intentional memory layer for your AI agents"
  homepage "https://github.com/Fail-Safe/Noema"

  binary "noema"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/noema"]
  end
end
