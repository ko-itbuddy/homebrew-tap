class GungyeWiki < Formula
  desc "Knowledge base with checked sources"
  homepage "https://github.com/ko-itbuddy/gungye-wiki"
  url "https://github.com/ko-itbuddy/gungye-wiki/releases/download/v0.10.1/gungye-wiki-0.10.1.tar.gz"
  sha256 "55da1ab558fe112278d8d8c1c95f2caa878ca6adfcd845b7f77d1dcd6a59b047"
  license "Elastic-2.0"

  depends_on "uv"

  def install
    libexec.install Dir["*", ".[!.]*"]
    (bin/"gye").write <<~SH
      #!/bin/sh
      export PATH="#{formula_opt_bin("uv")}:$PATH"
      export GUNGYE_WIKI_CACHE_DIR="${GUNGYE_WIKI_CACHE_DIR:-$HOME/.cache/gungye-wiki}"
      export UV_PROJECT_ENVIRONMENT="${UV_PROJECT_ENVIRONMENT:-$GUNGYE_WIKI_CACHE_DIR/homebrew-#{version}}"
      exec /bin/sh "#{libexec}/scripts/gye" "$@"
    SH
  end

  test do
    assert_match "Gungye Wiki 0.10.1", shell_output("#{bin}/gye --version")
  end
end
