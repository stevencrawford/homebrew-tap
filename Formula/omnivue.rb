class Omnivue < Formula
  desc "AI/LLM session manager for coding agents"
  homepage "https://github.com/stevencrawford/omnivue"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/stevencrawford/omnivue/releases/download/v0.3.2/omnivue_darwin_arm64.zip"
    sha256 "ff6a9ebcba33c0e30ac3aee70b6b5fc8b8fb12ca2ef847248532d3ebf51bb53c"
  else
    url "https://github.com/stevencrawford/omnivue/releases/download/v0.3.2/omnivue_darwin_amd64.zip"
    sha256 "346e81fd2a827a7deb97d39b2ceaae2d7565290013b9f9a31bed87b2f5e7da81"
  end

  def install
    bin.install "omnivue"
  end

  test do
    system "#{bin}/omnivue", "--version"
  end
end
