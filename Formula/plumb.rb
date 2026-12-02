class Plumb < Formula
  desc "Keep mobile UI code true to a Figma design"
  homepage "https://github.com/OneXeor-Dev/plumb"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/OneXeor-Dev/plumb/releases/download/v0.4.0/plumb_0.4.0_darwin_arm64.tar.gz"
      sha256 "a22dc0e4b7a82b168c08a43f622881e5ed8c5478988474f6aee5948478e70f57"
    end
    on_intel do
      url "https://github.com/OneXeor-Dev/plumb/releases/download/v0.4.0/plumb_0.4.0_darwin_amd64.tar.gz"
      sha256 "a7841c75fe5308e366cacba22a3ee8a825f0f1b8a6572ea5f861023a856fd4e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OneXeor-Dev/plumb/releases/download/v0.4.0/plumb_0.4.0_linux_arm64.tar.gz"
      sha256 "c6654dbf192852b6793bcd78f4f58319d03acbdbaafdf6bccc8bb283f66ca334"
    end
    on_intel do
      url "https://github.com/OneXeor-Dev/plumb/releases/download/v0.4.0/plumb_0.4.0_linux_amd64.tar.gz"
      sha256 "4ce810dd9ae6e863759bc457f7b5c5aba67be549a9dda4887dc7038bd80984f3"
    end
  end

  def install
    bin.install "plumb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plumb version")
  end
end
