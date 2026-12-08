class Vitra < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://github.com/dglassow/Vitra"
  url "https://github.com/dglassow/Vitra/releases/download/v18.5.3/vitra-darwin-arm64.tar.gz"
  version "18.5.3"
  sha256 "040480d74615b681c044a621f877ecf8cffc289de49e2820694e5165ea974252"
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
