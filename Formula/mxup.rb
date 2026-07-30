class Mxup < Formula
  desc "Declarative tmux session manager with reconciliation"
  homepage "https://github.com/Recognized/mxup"
  url "https://github.com/Recognized/mxup/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "aa5a7b7f1084c27f81636a02e0650cb7de29af2389f6165a37d5d08dd18ac2fb"
  license "MIT"
  head "https://github.com/Recognized/mxup.git", branch: "main"

  depends_on "tmux"
  depends_on "ruby"

  def install
    libexec.install "lib", "bin", "README.md", "LICENSE"
    (bin/"mxup").write <<~SH
      #!/bin/bash
      exec "#{Formula["ruby"].opt_bin}/ruby" -I "#{libexec}/lib" "#{libexec}/bin/mxup" "$@"
    SH
    (bin/"mxup").chmod 0755
  end

  test do
    assert_match "mxup #{version}", shell_output("#{bin}/mxup --version")
  end
end
