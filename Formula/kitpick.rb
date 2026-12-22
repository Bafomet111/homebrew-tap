class Kitpick < Formula
  desc "Find, install, and remove command-line tools"
  homepage "https://github.com/Bafomet111/kitpick"
  version "1.2.1"

  on_macos do
    on_arm do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-darwin-arm64.tar.gz"
      sha256 "07d4043cd18fa2bbfeebb8c5518af7ff3349631df6895f594eaf835de0e13b55"
    end
    on_intel do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-darwin-amd64.tar.gz"
      sha256 "7a0be5f2fc34837933b6cb8d0d8b7d49351cd9f5a86be232489a98c49846d08a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-linux-arm64.tar.gz"
      sha256 "7c673400861acd25993e8c46a1ffda4dc522cacc31d2a149cbeea7c025a3fe7e"
    end
    on_intel do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-linux-amd64.tar.gz"
      sha256 "d211dbe1240d061104b292e3b98cc18f7bd4ac1d04714e335877ffd293366d8d"
    end
  end

  def install
    bin.install "kitpick"
  end

  test do
    assert_match "kitpick v#{version} ", shell_output("#{bin}/kitpick --version")
  end
end
