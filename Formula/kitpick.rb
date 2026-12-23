class Kitpick < Formula
  desc "Find, install, and remove command-line tools"
  homepage "https://github.com/Bafomet111/kitpick"
  version "1.2.2"

  on_macos do
    on_arm do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-darwin-arm64.tar.gz"
      sha256 "cc7384098dda5daea5769e55bedc63193764fe05c808f910c2989873cf5b0400"
    end
    on_intel do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-darwin-amd64.tar.gz"
      sha256 "c9af9094c1301da47b1087caf05dd9e086d8cd788d418230c76fa7a8d03fd369"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-linux-arm64.tar.gz"
      sha256 "e6f10a786c171573305f12cee73cb2b8e6fe0615d184cbcb7e30b86e29668f33"
    end
    on_intel do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-linux-amd64.tar.gz"
      sha256 "5eccb5db5a927f9983c328b2aee6a7fe3f07d3f873058840178d09ae2f69ed59"
    end
  end

  def install
    bin.install "kitpick"
  end

  test do
    assert_match "kitpick v#{version} ", shell_output("#{bin}/kitpick --version")
  end
end
