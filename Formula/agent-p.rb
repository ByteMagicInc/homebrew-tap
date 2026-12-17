class AgentP < Formula
  desc "A fast podcast downloader with customizable ID3 tagging"
  homepage "https://github.com/ByteMagicInc/AgentP"
  version "0.5.1"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.1/agent-p-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "1fcf529e7092416ca2847b08b3c584cf4c95d5cb5b0bef14982a616a7ced2c2d"
    else
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.1/agent-p-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "4a64c26af83065d7c7b7e58810612c929760247cab696402fd0a28e0b7e4bc4f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.1/agent-p-v0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59db727781c943ebf7114a242e4802a3246efed4ed68c1ca99ec2033b5a7dc3e"
    else
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.1/agent-p-v0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e63d51648424807786f64e0d9bbd490347af683560e8b14b38787c8c21ef1404"
    end
  end

  def install
    bin.install "agentp"
  end

  def caveats
    <<~CAVEATS
      AgentP can convert M4A, AAC, Ogg, FLAC and WAV episodes to MP3 with the
      optional Convert To MP3 setting. That needs ffmpeg:
        brew install ffmpeg
    CAVEATS
  end

  test do
    system "#{bin}/agentp", "--help"
  end
end
