class Shelf < Formula
  desc "CLI for cataloguing files by metadata-driven rules"
  homepage "https://github.com/franzos/shelf"
  version "0.1.3"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/franzos/shelf/releases/download/v#{version}/shelf-aarch64-apple-darwin.tar.gz"
      sha256 "b587b061cef143fe590df6265373cdf73299ad90fc856aec8857b252a000a791"
    else
      url "https://github.com/franzos/shelf/releases/download/v#{version}/shelf-x86_64-apple-darwin.tar.gz"
      sha256 "b587b061cef143fe590df6265373cdf73299ad90fc856aec8857b252a000a791"
    end
  end

  on_linux do
    url "https://github.com/franzos/shelf/releases/download/v#{version}/shelf-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "b587b061cef143fe590df6265373cdf73299ad90fc856aec8857b252a000a791"
  end

  def install
    bin.install "shelf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shelf --version")
  end
end
