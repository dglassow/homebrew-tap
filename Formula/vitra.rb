class Vitra < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://github.com/dglassow/Vitra"
  url "https://github.com/dglassow/Vitra/releases/download/v18.5.5/vitra-darwin-arm64.tar.gz"
  version "18.5.5"
  sha256 "676c912445f5768c3dfd16b9e59397190595b3d32a117223577c4c05e1f4dfb3"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "vitra"
    pkgshare.install "LICENSE", "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match "vitra/#{version}", shell_output("#{bin}/vitra --version")
  end
end
