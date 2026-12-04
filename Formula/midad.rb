class Midad < Formula
  desc "A Markdown file that runs"
  homepage "https://github.com/mdexec/midad"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mdexec/midad/releases/download/v#{version}/midad-aarch64-apple-darwin.tar.gz"
      sha256 "27add290dbf9765784415ce3527b521b0090b546ed95acb069d02e6499dd18d6"
    end
    on_intel do
      url "https://github.com/mdexec/midad/releases/download/v#{version}/midad-x86_64-apple-darwin.tar.gz"
      sha256 "99cf3003ca02b66edb15e60f0c49309813eda4acde124752ff34c2ee7d42a5fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mdexec/midad/releases/download/v#{version}/midad-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "72b8fbdf6ecf36ef4d4c91a2512c5c31af3a1dc09772c18e54622cdda3f8c0bf"
    end
    on_intel do
      url "https://github.com/mdexec/midad/releases/download/v#{version}/midad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2cbdd9514aeda78e7d5b9a122be07b45478040734e00176ce42c738a311ef4d2"
    end
  end

  def install
    bin.install "midad"
  end

  test do
    assert_match "midad", shell_output("#{bin}/midad --version")
    system "#{bin}/midad", "new", "brewtest"
    system "#{bin}/midad", "check", "brewtest/main.md"
  end
end
