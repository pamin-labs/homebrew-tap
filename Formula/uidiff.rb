class Uidiff < Formula
  desc "Align moved screenshot content and box visual changes"
  homepage "https://github.com/pamin-labs/uidiff"
  version "0.0.6"
  license "MIT"

  on_macos do
    on_intel do
      url "https://uidiff.paminlabs.com/download/v0.0.6/uidiff-0.0.6-macos-x64.tar.gz"
      sha256 "d7716a0efa795bc9e91635cc534bcdee96631421e7fb2118ccc616f252fd9387"
    end
    on_arm do
      url "https://uidiff.paminlabs.com/download/v0.0.6/uidiff-0.0.6-macos-arm64.tar.gz"
      sha256 "53f67aa4b773517ec7e3672fc7b4b8b17eafb45f04244f78e649f864318e7505"
    end
  end
  on_linux do
    on_intel do
      url "https://uidiff.paminlabs.com/download/v0.0.6/uidiff-0.0.6-linux-x64.tar.gz"
      sha256 "c3ce3e4a32481fa7c3f9279a33f76b072dafa62ce49a7290a2e6ffb67b8e944e"
    end
    on_arm do
      url "https://uidiff.paminlabs.com/download/v0.0.6/uidiff-0.0.6-linux-arm64.tar.gz"
      sha256 "1f8c7b2b3cacd19017b92efa91609846fd3abea6c5bce2194e55cb0060d8a49f"
    end
  end

  def install
    bin.install "uidiff"
    pkgshare.install "LICENSE", "THIRD_PARTY_NOTICES"
  end

  test do
    assert_match "uidiff", shell_output("#{bin}/uidiff --help")
  end
end
