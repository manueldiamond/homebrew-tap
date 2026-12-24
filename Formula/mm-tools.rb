class MmTools < Formula
  desc "Terminal chat for the coding agents installed on your Mac"
  homepage "https://github.com/manueldiamond/homebrew-tap"
  url "https://github.com/manueldiamond/homebrew-tap/releases/download/mmt-0.3.0/mmt-0.3.0-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "f445ecf6065f231807e842328491cb859d3aec485893cb4e699a7a2efb048d3c"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "mmt", "mmt-voice"
    # One program: the chat and the command line, under whichever name is typed.
    bin.install_symlink bin/"mmt" => "mmtools"
    bin.install_symlink bin/"mmt" => "mmcli"
    prefix.install "THIRD-PARTY-NOTICES"
  end

  def caveats
    <<~EOS
      Run `mmt` to open the chat. The first time, it asks a few questions:
      how freely agents may work, voice (a 1.2 GB download, off if you say
      no), and starting at login.

      The same command is the command line: `mmt help` lists everything.
      `mmtools` and `mmcli` are other names for it.
    EOS
  end

  test do
    %w[mmt mmtools mmcli].each do |name|
      assert_equal version.to_s, shell_output("#{bin}/#{name} version").strip
    end
  end
end
