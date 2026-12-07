class Mtop < Formula
  desc "htop for your local AI"
  homepage "https://github.com/eladser/mtop"
  version "1.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eladser/mtop/releases/download/v1.8.0/mtop_1.8.0_darwin_arm64.zip"
      sha256 "b6db0bb6db03bba1e8de1b6ae37f474b5cce546c4a8c4fe9da5ce56bdbe86c02"
    end
    on_intel do
      url "https://github.com/eladser/mtop/releases/download/v1.8.0/mtop_1.8.0_darwin_amd64.zip"
      sha256 "e915ef607f1c34f4337411a52c75309e5b3ca39a2b92aee16d400271c852d2e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eladser/mtop/releases/download/v1.8.0/mtop_1.8.0_linux_arm64.zip"
      sha256 "db35389fa9a267e0f3da55e5c1ad6df838acc74c605352b783de60bf58942671"
    end
    on_intel do
      url "https://github.com/eladser/mtop/releases/download/v1.8.0/mtop_1.8.0_linux_amd64.zip"
      sha256 "ddd714c4caa174d0334f08d1d7071f861241ac48c79f60c820361ff265522e61"
    end
  end

  def install
    bin.install "mtop"
  end

  test do
    assert_match "mtop 1.8.0", shell_output("#{bin}/mtop -version")
  end
end
