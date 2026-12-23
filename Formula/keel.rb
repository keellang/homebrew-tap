class Keel < Formula
  desc "GC-first, 5-axis orthogonal programming language with a zero-OCaml self-hosted compiler"
  homepage "https://keellang.github.io"
  version "1.2.0"
  license :cannot_represent # LicenseRef-MITNC-1.0 (MIT + NO CLAUDE License)

  on_macos do
    on_arm do
      url "https://github.com/keellang/keel/releases/download/v#{version}/keel-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "8ac29817c0122668e0085179e971a67d92aab1a415758bb2359b88f61f5b7f2b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/keellang/keel/releases/download/v#{version}/keel-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6abf3561a06fdf6dfda5ab1ffc6552a3b63a6bcafd3a55607993edbabd9ffc40"
      depends_on "llvm"
    end
  end

  def install
    libexec.install "bin", "runtime", "std"
    chmod 0755, libexec/"bin/keel"
    bin.write_exec_script libexec/"bin/keel"
    doc.install "README.md", "CHANGELOG.md", "LICENSE"
  end

  test do
    assert_match "keel #{version}", shell_output("#{bin}/keel --version")
    system bin/"keel", "new", "hello"
    cd "hello" do
      output = shell_output("#{bin}/keel run --eval")
      assert_match "hello from hello", output
    end
  end
end
