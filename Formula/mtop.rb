class Mtop < Formula
  desc "htop for your local AI"
  homepage "https://github.com/eladser/mtop"
  version "1.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eladser/mtop/releases/download/v1.9.0/mtop_1.9.0_darwin_arm64.zip"
      sha256 "d3b8d90520a19d40d1bc9a490d255b9078803ee8e12538aacc9b0908fab9138d"
    end
    on_intel do
      url "https://github.com/eladser/mtop/releases/download/v1.9.0/mtop_1.9.0_darwin_amd64.zip"
      sha256 "f8e68e2e0b769deb5a7fe720893e22983d3b680d1375fdcf5f8cf82e5ad39fbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eladser/mtop/releases/download/v1.9.0/mtop_1.9.0_linux_arm64.zip"
      sha256 "f039e1785575bb57be347a76c407db04def55c7347823ee256c8040b61455758"
    end
    on_intel do
      url "https://github.com/eladser/mtop/releases/download/v1.9.0/mtop_1.9.0_linux_amd64.zip"
      sha256 "29adae7e0bedcb92a5640e9190bab2a41b11e3c4075f7f519abfe13493197079"
    end
  end

  def install
    bin.install "mtop"
  end

  test do
    assert_match "mtop 1.9.0", shell_output("#{bin}/mtop -version")
  end
end
