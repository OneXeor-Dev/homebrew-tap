class Plumb < Formula
  desc "Keep mobile UI code true to a Figma design"
  homepage "https://github.com/OneXeor-Dev/plumb"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/OneXeor-Dev/plumb/releases/download/v0.5.0/plumb_0.5.0_darwin_arm64.tar.gz"
      sha256 "a20d09a6d83b504b4c30381b96c68ebac280440b85765c51fee7fd31918b87c1"
    end
    on_intel do
      url "https://github.com/OneXeor-Dev/plumb/releases/download/v0.5.0/plumb_0.5.0_darwin_amd64.tar.gz"
      sha256 "b5f779235f150c930f16e414978b3b9601cf6fee1494f94a25d5274e7eb0aaa0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OneXeor-Dev/plumb/releases/download/v0.5.0/plumb_0.5.0_linux_arm64.tar.gz"
      sha256 "aa37aba9ccb0c93f0d6a4f4c9685fe33404a5697afb7810fe8e2258ad71ea5cb"
    end
    on_intel do
      url "https://github.com/OneXeor-Dev/plumb/releases/download/v0.5.0/plumb_0.5.0_linux_amd64.tar.gz"
      sha256 "ce733be4cc6140f74c57513a41419bc01761ed4e8a5ed9104a77aae0e29aeea8"
    end
  end

  def install
    bin.install "plumb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plumb version")
  end
end
