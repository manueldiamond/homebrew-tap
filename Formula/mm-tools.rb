class MmTools < Formula
  desc "Terminal chat for the coding agents installed on your Mac"
  homepage "https://github.com/manueldiamond/homebrew-tap"
  url "https://github.com/manueldiamond/homebrew-tap/releases/download/mmt-0.4.0/mmt-0.4.0-macos-arm64.tar.gz"
  version "0.4.0"
  sha256 "6b8c1c21ea2d05d39009e0f21f90021ea6c0304a5b9a8b857816c17726f7ccfa"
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
      how freely agents may work, voice (a 2 GB download, only if you say
      yes), and starting at login. Then it says what is missing here.

      Coming from another Mac: `mmt export` there, `mmt import <file>` here.

      To remove it, stop it first, or macOS keeps trying to start it:
        mmt service remove; mmt down; brew uninstall mm-tools
      Chats and settings stay in ~/.local/share/mmtools-suite.
    EOS
  end

  test do
    %w[mmt mmtools mmcli].each do |name|
      assert_equal version.to_s, shell_output("#{bin}/#{name} version").strip
    end
  end
end
