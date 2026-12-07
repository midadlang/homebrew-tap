# Homebrew formula for midad.
#
# This is a copy of `Formula/midad.rb` in midadlang/homebrew-tap, the tap
# `brew install midadlang/tap/midad` reads. Update both together: the version from
# the tag (`v0.2.1` -> "0.2.1"), and each sha256 from the `.sha256` file the
# release workflow uploads next to its archive.
class Midad < Formula
  desc "A Markdown file that runs"
  homepage "https://github.com/midadlang/midad"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/midadlang/midad/releases/download/v#{version}/midad-aarch64-apple-darwin.tar.gz"
      sha256 "1a693d4b327998398257c18ca2a2139b9abfb8a61464a60e1750951a5e2342ac"
    end
    on_intel do
      url "https://github.com/midadlang/midad/releases/download/v#{version}/midad-x86_64-apple-darwin.tar.gz"
      sha256 "bd8f3a76d920d6423e2b0543587434361fe38714b161de16450258f4ca4a4a92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/midadlang/midad/releases/download/v#{version}/midad-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55e078f6122d401d258092ab79019cb3b349dd2e28b15ca240ac7d88d99c3c3f"
    end
    on_intel do
      url "https://github.com/midadlang/midad/releases/download/v#{version}/midad-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7e28d284d612f5ec80ab7c0378c960b47669f0fd5bff3f9b1a4baee2462d84d"
    end
  end

  def install
    # The binary looks for libmidad_rt.a next to itself before anywhere else,
    # and the Cranelift whole-program build links against it. Both live in
    # libexec, with the command a symlink from bin, so the archive is beside the
    # binary that searches for it and bin stays binaries only.
    libexec.install "midad"
    libexec.install "libmidad_rt.a"
    bin.install_symlink libexec/"midad"
  end

  test do
    assert_match "midad", shell_output("#{bin}/midad --version")
    system "#{bin}/midad", "new", "brewtest"
    system "#{bin}/midad", "check", "brewtest/main.md"
    # A whole-program native build links the runtime archive, so this fails if
    # the archive did not land beside the binary. The scaffolded program serves,
    # and a whole-program build cannot serve, so this compiles a small program
    # that only computes.
    (testpath/"plain.md").write <<~MD
      ---
      midad: "0.1"
      module: plain
      entry: main
      ---
      ```fn
      function main() {
        print("ok");
      }
      ```
    MD
    system "#{bin}/midad", "build", "plain.md", "--native-all", "--backend", "cranelift", "-o", "plain-bin"
    assert_match "ok", shell_output("./plain-bin")
  end
end
