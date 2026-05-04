class ObsCli < Formula
  desc "Command-line interface for OBS Studio via obs-websocket protocol"
  homepage "https://github.com/cdavis-code/obs_websocket"
  url "https://github.com/cdavis-code/obs_websocket/archive/refs/tags/v5.7.0.tar.gz"
  sha256 "da76824d25dff18ab672d7cd618fbb7cb969a0a7833cce4af1e56f9941a4244a"
  license "MIT"
  version "5.7.0"

  depends_on "dart" => :build

  def install
    # Navigate to the obs_cli package directory
    cd "packages/obs_cli" do
      system "dart", "pub", "get"
      system "dart", "compile", "exe", "bin/obs.dart", "-o", "obs"
      bin.install "obs"
    end
  end

  test do
    system "#{bin}/obs", "--version"
  end
end
