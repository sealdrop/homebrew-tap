class Sealdrop < Formula
  desc "End-to-end encrypted file transfers from the terminal"
  homepage "https://sealdrop.io"
  version "0.4.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sealdrop/sealdrop-cli/releases/download/v0.4.3/sealdrop-0.4.3-macos-arm64", using: :nounzip
    sha256 "637f442edb85c3767661a744be4c6516e9886b87c9a1b3eab8a29d604b7fa51a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sealdrop/sealdrop-cli/releases/download/v0.4.3/sealdrop-0.4.3-linux-arm64", using: :nounzip
      sha256 "1661464ce8e59eae1c21261daa391c3e469f792465cc2713c00f402dd6b507ce"
    end
    on_intel do
      url "https://github.com/sealdrop/sealdrop-cli/releases/download/v0.4.3/sealdrop-0.4.3-linux-x64", using: :nounzip
      sha256 "f7121ee3b94985ca71ef8d70a1a0ec414fe3f9a06cb243773db78c168bca2042"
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
