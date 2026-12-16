class AgentP < Formula
  desc "A fast podcast downloader with customizable ID3 tagging"
  homepage "https://github.com/ByteMagicInc/AgentP"
  version "0.5.0"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.0/agent-p-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "4893639a48ab44924635c13def71e55654be556feba2fd4e57e333cee60ea5d4"
    else
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.0/agent-p-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "b70fd601f690325660447eccd2d035904b8b37cfb47b135aa2356dadce74ac4e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.0/agent-p-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7ee724f2b5b9537e0ed46e3dea07ddce6c68d0efa8e3ef6cc18008d0d2f49c0"
    else
      url "https://github.com/ByteMagicInc/AgentP/releases/download/v0.5.0/agent-p-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d8b17998e3f6b35c2c453711bde35373a936fab2a9c4fc4f879541fec2335852"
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
