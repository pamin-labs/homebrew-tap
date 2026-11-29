class Uidiff < Formula
  desc "Align moved screenshot content and box visual changes"
  homepage "https://github.com/pamin-labs/uidiff"
  version "0.0.5"
  license "MIT"

  on_macos do
    on_intel do
      url "https://uidiff.paminlabs.com/download/v0.0.5/uidiff-0.0.5-macos-x64.tar.gz"
      sha256 "875a506f6e945d7b577f4e04cef05ce9fe3fe25d736da8afebc621fe3c37197e"
    end
    on_arm do
      url "https://uidiff.paminlabs.com/download/v0.0.5/uidiff-0.0.5-macos-arm64.tar.gz"
      sha256 "85084c2000ba568d325e6843417bc3cfffc81c0468ffc430893fb00aec326c3e"
    end
  end
  on_linux do
    on_intel do
      url "https://uidiff.paminlabs.com/download/v0.0.5/uidiff-0.0.5-linux-x64.tar.gz"
      sha256 "6442ff2de46624e9d631940c4a1babbcb1ed0366870caed8ff73dc14a6f89081"
    end
    on_arm do
      url "https://uidiff.paminlabs.com/download/v0.0.5/uidiff-0.0.5-linux-arm64.tar.gz"
      sha256 "4b3a889d609c18b68c9f647f790e720b78ee5300ce853a9c7e81c45e5843002a"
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
