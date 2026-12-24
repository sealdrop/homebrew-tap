class Sealdrop < Formula
  desc "End-to-end encrypted file transfers from the terminal"
  homepage "https://sealdrop.io"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sealdrop/sealdrop-cli/releases/download/v0.5.0/sealdrop-0.5.0-macos-arm64", using: :nounzip
    sha256 "bd42b030b800d629adb162a31f36014f13113b94845867a82cbbba0a34fea5a1"
  end

  on_linux do
    on_arm do
      url "https://github.com/sealdrop/sealdrop-cli/releases/download/v0.5.0/sealdrop-0.5.0-linux-arm64", using: :nounzip
      sha256 "8c229dd8c940cfa1f2fdeb2d253f5d05987c7e51604ce834752911f760d81656"
    end
    on_intel do
      url "https://github.com/sealdrop/sealdrop-cli/releases/download/v0.5.0/sealdrop-0.5.0-linux-x64", using: :nounzip
      sha256 "22bd3f50b9378beb649d4979d5c71aaf074c4e80f6b5f7e2bc71506320e7ffb4"
    end
  end

  def install
    binary = if OS.mac?
      "sealdrop-#{version}-macos-arm64"
    elsif Hardware::CPU.arm?
      "sealdrop-#{version}-linux-arm64"
    else
      "sealdrop-#{version}-linux-x64"
    end
    bin.install binary => "sealdrop"
  end

  def caveats
    <<~EOS
      To upgrade a Homebrew-managed SealDrop installation, run:
        brew upgrade sealdrop

      Intel macOS users should install via npm (Node.js 22+):
        npm install --global @sealdrop/cli
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/sealdrop --version").strip
  end
end
