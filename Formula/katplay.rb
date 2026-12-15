class Katplay < Formula
  desc "PlayStation Remote Play in your terminal"
  homepage "https://github.com/h4ks-com/katplay"
  version "0.1.2"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/h4ks-com/katplay/releases/download/v0.1.2/katplay-aarch64-apple-darwin.tar.gz"
      sha256 "3cf35030dcc13f6a68c3ce1973dd1b8c2be696b63f213218c3df6b39580db35a"
    end
    on_intel do
      url "https://github.com/h4ks-com/katplay/releases/download/v0.1.2/katplay-x86_64-apple-darwin.tar.gz"
      sha256 "c7bcf59cd09cff117669f63f34016d3abd485c3e595d4362d6558d6959d75926"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/h4ks-com/katplay/releases/download/v0.1.2/katplay-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1f0460b91bb6442cafd9ad8b5f0607fa8ef322365659d8206decfc70046f6a82"
    end
    on_intel do
      url "https://github.com/h4ks-com/katplay/releases/download/v0.1.2/katplay-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd2c4d54171e57a3bb3201956af0146cdff5be969d94fae7b831eb1d897cc537"
    end
  end

  def install
    bin.install "katplay"
  end

  test do
    assert_match "usage: katplay", shell_output("#{bin}/katplay --help 2>&1", 1)
  end
end
