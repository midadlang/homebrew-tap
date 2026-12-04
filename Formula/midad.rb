class Midad < Formula
  desc "A Markdown file that runs"
  homepage "https://github.com/mdexec/midad"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mdexec/midad/releases/download/v#{version}/midad-aarch64-apple-darwin.tar.gz"
      sha256 "c131f6fe10904e168573ba3a08c2c62f77fb51a95a468a450ca6d6eb94252311"
    end
    on_intel do
      url "https://github.com/mdexec/midad/releases/download/v#{version}/midad-x86_64-apple-darwin.tar.gz"
      sha256 "ae8a09b3db2903d1e5d6ffebd5fb410d6f7c1e446f345411d139f36797e5013b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mdexec/midad/releases/download/v#{version}/midad-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "822a59a6e77bd2f2a9919b172a361a11c7556c86925e469b7126329dd7b7f7a0"
    end
    on_intel do
      url "https://github.com/mdexec/midad/releases/download/v#{version}/midad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1d8c2a5916a68855055590d62eb97dbabbbb6eb43aa4fe96af6089b89925d34"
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
