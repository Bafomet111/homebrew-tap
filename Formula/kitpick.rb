class Kitpick < Formula
  desc "Find, install, and remove command-line tools"
  homepage "https://github.com/Bafomet111/kitpick"
  version "1.2.0"

  on_macos do
    on_arm do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-darwin-arm64.tar.gz"
      sha256 "a06598021539736df8d246faa548d53dd5e6c66b9ecddca9e7803c773a75ffe1"
    end
    on_intel do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-darwin-amd64.tar.gz"
      sha256 "a3fcd37c4a4677a237ed6420018047430866c96c86486695a6bac5ebecde692b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-linux-arm64.tar.gz"
      sha256 "a42d3e44a7982fb4bbfdf3da1c2fb5398aa3ce1659d1404bc9a66229c0cedbfd"
    end
    on_intel do
      url "https://github.com/Bafomet111/kitpick/releases/download/v#{version}/kitpick-linux-amd64.tar.gz"
      sha256 "11088ae5110e5f41998b334f5516a836c9503a35680bd2de8732d3b2e853572b"
    end
  end

  def install
    bin.install "kitpick"
  end

  test do
    assert_match "kitpick v#{version} ", shell_output("#{bin}/kitpick --version")
  end
end
