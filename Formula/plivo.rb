class Plivo < Formula
  desc "Command-line interface for the Plivo API"
  homepage "https://github.com/plivo/plivo-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.5.1/plivo_darwin_arm64"
      sha256 "8fd32a4d9cc69217d3c7ec0bd828fcaf5014772b2f4f343214b9e7a24d9553cb"
    end
    on_intel do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.5.1/plivo_darwin_amd64"
      sha256 "4cb1db844f1392c4b2ff219b269c8514d26ef81c302bfefbceffd8bf629c7626"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.5.1/plivo_linux_arm64"
      sha256 "00214c344616e80222d51cb6a8e952f7110353df1362372b5967d5b0f9c88215"
    end
    on_intel do
      url "https://github.com/plivo/plivo-cli/releases/download/v1.5.1/plivo_linux_amd64"
      sha256 "b690c8c570fad682c40781ace0652b3322fa853e14469e9c0569e54a77d5f07e"
    end
  end

  def install
    bin.install Dir["plivo_*"].first => "plivo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plivo --version")
  end
end
