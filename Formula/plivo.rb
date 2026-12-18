class Plivo < Formula
  desc "Command-line interface for the Plivo API"
  homepage "https://github.com/plivo/plivo-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.6.0/plivo_darwin_arm64"
      sha256 "881954578072183218a06d26df59c6e28828149323f71bcbcf00df2fcb4e966e"
    end
    on_intel do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.6.0/plivo_darwin_amd64"
      sha256 "1eccc860af903d70b1a1e5c8e7c3cea9a1f695dfd4ef56e3747c8563d2a05017"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.6.0/plivo_linux_arm64"
      sha256 "dbb4440a189b4f6f52251f003251335d64574e17c7b8c5d9f87cc0542398d7dc"
    end
    on_intel do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.6.0/plivo_linux_amd64"
      sha256 "22d233899b53c6642878c0ab91a222895fc4384efc594625084685a265323609"
    end
  end

  def install
    bin.install Dir["plivo_*"].first => "plivo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plivo --version")
  end
end
