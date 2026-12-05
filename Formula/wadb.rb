class Wadb < Formula
  desc "Pair Android devices over ADB Wi-Fi using a terminal QR code"
  homepage "https://github.com/LinDevHard/wadb"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/LinDevHard/wadb/releases/download/v1.4.0/wadb-darwin-arm64-1.4.0.tar.gz"
      sha256 "b5d34185d1054d6570426b182d316cb9b74a290257a8225c548235b7b422947e"
    end

    on_intel do
      url "https://github.com/LinDevHard/wadb/releases/download/v1.4.0/wadb-darwin-amd64-1.4.0.tar.gz"
      sha256 "9e67d09edcd70d00abbd88c07543bdc955117812eca62fc2aaa8fe36dd399e84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LinDevHard/wadb/releases/download/v1.4.0/wadb-linux-arm64-1.4.0.tar.gz"
      sha256 "89357423c6cf70ca0f95c2c27bd66d346fe5e336fcde9c243a52689861b79776"
    end

    on_intel do
      url "https://github.com/LinDevHard/wadb/releases/download/v1.4.0/wadb-linux-amd64-1.4.0.tar.gz"
      sha256 "2cf2e0765c5e19c2f9647b8278cfaa601bc0380abe76d989b20ab1554ddf8652"
    end
  end

  def install
    bin.install "wadb"
    doc.install "README.md"
    man1.install "man/wadb.1"
    bash_completion.install "completions/wadb.bash" => "wadb"
    zsh_completion.install "completions/wadb.zsh" => "_wadb"
    fish_completion.install "completions/wadb.fish" => "wadb.fish"
  end

  def caveats
    <<~EOS
      wadb shells out to adb for Android wireless pairing.
      Install Android platform-tools if adb is not already available:
        brew install --cask android-platform-tools
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wadb --version")
    assert_match "pair Android devices", shell_output("#{bin}/wadb --help 2>&1")
  end
end
