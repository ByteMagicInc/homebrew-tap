class AgentP < Formula
  desc "A fast podcast downloader with customizable ID3 tagging"
  homepage "https://github.com/ByteMagicInc/AgentP"
  version "0.5.2"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.2/agent-p-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "7406fd77c1839e7b1131fd5ec974b5f9fedf1c81615deddd3d057d206990017a"
    else
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.2/agent-p-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "286a930e848c5818f6ce40a180ac174d07afc2b5bd918fded3e9e241f7354b36"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.2/agent-p-v0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30ab8c3ce784d8f0f2784530fe22de81baec37cbd349e9f97088c60d0115a3ba"
    else
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.2/agent-p-v0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f074c5ec34f14c04036ec2ece54a3f46879cbe8bfa633f2dac364877b10ef46"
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
