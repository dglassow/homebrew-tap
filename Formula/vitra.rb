class Vitra < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://github.com/dglassow/Vitra"
  url "https://github.com/dglassow/Vitra/releases/download/v18.5.4/vitra-darwin-arm64.tar.gz"
  version "18.5.4"
  sha256 "f6b4425b0bab6061c99e29285886cb3ff7728252cc13e7d89482f724086e109c"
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
