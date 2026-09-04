class Mxup < Formula
  desc "Declarative tmux session manager with reconciliation"
  homepage "https://github.com/Recognized/mxup"
  url "https://github.com/Recognized/mxup/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "08666b166ccf0c5d484bd0924a02b957282572cb69ff8a99a6cd89447e492483"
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
