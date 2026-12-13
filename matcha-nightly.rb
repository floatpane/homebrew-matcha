class MatchaNightly < Formula
  desc "A beautiful and functional email client for your terminal (nightly)"
  homepage "https://matcha.email"
  version "nightly-12aa182"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/floatpane/matcha/releases/download/nightlyv0/matcha_nightly_darwin_amd64.tar.gz"
      sha256 "484eb8b4b604f70264822fb5d48911aff48e05fa625e69ac0eb9e5acb42345e5"
    else
      url "https://github.com/floatpane/matcha/releases/download/nightlyv0/matcha_nightly_darwin_arm64.tar.gz"
      sha256 "7d599f9fcaa276a50d456406eb27561d5f8c49b4b485ab515f8dfe2c5ce8be7e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/floatpane/matcha/releases/download/nightlyv0/matcha_nightly_linux_amd64.tar.gz"
      sha256 "15fb3c56a1c8e6aa3d5a4a6c18d4df4ad5414e55b23a7ac0ebfc1b960d9fa0d4"
    else
      url "https://github.com/floatpane/matcha/releases/download/nightlyv0/matcha_nightly_linux_arm64.tar.gz"
      sha256 "a52f4d7671f68d5e13bc92d690d6bb6532aa54cad3d0456b980e770a92faa714"
    end
  end

  def install
    bin.install "matcha"
  end

  test do
    system "#{bin}/matcha", "--version"
  end
end
