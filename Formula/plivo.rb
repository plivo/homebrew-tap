class Plivo < Formula
  desc "Command-line interface for the Plivo API"
  homepage "https://github.com/plivo/plivo-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.5.0/plivo_darwin_arm64"
      sha256 "438d6b7ec7363c770f32a47a5dec3a2a124a16ac9a422bbeccc7932d4b7134ce"
    end
    on_intel do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.5.0/plivo_darwin_amd64"
      sha256 "e8361b6ec93f195fd0754928a67b74e4b2c8a53897c88a8c68b15897b350239c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.5.0/plivo_linux_arm64"
      sha256 "2b3b72d49a6bf25d2195554ac33c3989eac5a0fe9e90ea670e6ed0178eed3cfd"
    end
    on_intel do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.5.0/plivo_linux_amd64"
      sha256 "cdaef390880f66818a2d0e6179d106d5c81fd61a1b54e330ea65827dfb31330b"
    end
  end

  def install
    bin.install Dir["plivo_*"].first => "plivo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plivo --version")
  end
end
