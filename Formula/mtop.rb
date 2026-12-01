class Mtop < Formula
  desc "htop for your local AI"
  homepage "https://github.com/eladser/mtop"
  version "1.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eladser/mtop/releases/download/v1.7.0/mtop_1.7.0_darwin_arm64.zip"
      sha256 "32c02ed9118e186124d9d15edd8d4b61dad1919ea8045c4eeb51161861cded66"
    end
    on_intel do
      url "https://github.com/eladser/mtop/releases/download/v1.7.0/mtop_1.7.0_darwin_amd64.zip"
      sha256 "e8e0a6e15eb872afe1149eb8e57ac54ff009ae106fb67f0492f75f1696f42bd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eladser/mtop/releases/download/v1.7.0/mtop_1.7.0_linux_arm64.zip"
      sha256 "f2fe24d760ea491b2997fead2cd1a38d22f62eaa5cade7eab1bd9648fceb709e"
    end
    on_intel do
      url "https://github.com/eladser/mtop/releases/download/v1.7.0/mtop_1.7.0_linux_amd64.zip"
      sha256 "715d9dafb5065e28755a34c6e59922a23d4d5e1ddffb98a51277b7b1517d10d3"
    end
  end

  def install
    bin.install "mtop"
  end

  test do
    assert_match "mtop 1.7.0", shell_output("#{bin}/mtop -version")
  end
end
