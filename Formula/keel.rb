class Keel < Formula
  desc "GC-first, 5-axis orthogonal programming language with a zero-OCaml self-hosted compiler"
  homepage "https://keellang.github.io"
  version "1.2.1"
  license :cannot_represent # LicenseRef-MITNC-1.0 (MIT + NO CLAUDE License)

  on_macos do
    on_arm do
      url "https://github.com/keellang/keel/releases/download/v#{version}/keel-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "bda221cf2572c088a86f610d765fcd5b1b34956b65dbb47e5b7de29ac8e36386"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/keellang/keel/releases/download/v#{version}/keel-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00af3b932e55005f2795ac7f62e5dce4160031df8e086c2923f7e024446fc4af"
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
