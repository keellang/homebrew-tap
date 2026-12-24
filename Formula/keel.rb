class Keel < Formula
  desc "GC-first, 5-axis orthogonal programming language with a zero-OCaml self-hosted compiler"
  homepage "https://keellang.github.io"
  version "1.3.0"
  license :cannot_represent # LicenseRef-MITNC-1.0 (MIT + NO CLAUDE License)

  on_macos do
    on_arm do
      url "https://github.com/keellang/keel/releases/download/v#{version}/keel-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "71993770f167344d649d7eafcaa793c7de353ffe75adc3d88dd3aea22f122b87"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/keellang/keel/releases/download/v#{version}/keel-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eddbaff976634dfd53eb449c67ade00af591912700b467c62178b7c7e5ebc8a7"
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
