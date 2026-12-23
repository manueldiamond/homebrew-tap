class MmTools < Formula
  desc "Terminal chat for the coding agents installed on your Mac"
  homepage "https://github.com/manueldiamond/homebrew-tap"
  url "https://github.com/manueldiamond/homebrew-tap/releases/download/mmt-0.2.1/mmt-0.2.1-macos-arm64.tar.gz"
  version "0.2.1"
  sha256 "5c1c5ec1e2c03dec571aaa09fdf36636aa8a5b5334a6b6a7ffa6d8392049c93f"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "mmt", "mmt-voice"
    prefix.install "THIRD-PARTY-NOTICES"
  end

  def caveats
    <<~EOS
      Run `mmt` to open it. It finds the coding agents already installed.
      Run `mmt service install` to start it at login.

      The first start downloads voice models in the background: about 1.2 GB,
      1.7 GB on disk. To skip them, put this line in
      ~/.local/share/mmtools-suite/config.toml before the first start:
        voice_worker = "off"
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/mmt version").strip
  end
end
