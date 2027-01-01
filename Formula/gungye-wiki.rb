class GungyeWiki < Formula
  desc "Knowledge base with checked sources"
  homepage "https://github.com/ko-itbuddy/gungye-wiki"
  url "https://github.com/ko-itbuddy/gungye-wiki/releases/download/v0.10.0/gungye-wiki-0.10.0.tar.gz"
  sha256 "8acea02f24a0b62c0c7eb6070addbb14e93b13c6d095c1f36f67afc025ceab5b"
  license "Elastic-2.0"

  depends_on "git"
  depends_on "uv"

  def install
    libexec.install Dir["*", ".[!.]*"]
    (bin/"gye").write <<~SH
      #!/bin/sh
      export PATH="#{formula_opt_bin("uv")}:#{formula_opt_bin("git")}:$PATH"
      export GUNGYE_WIKI_CACHE_DIR="${GUNGYE_WIKI_CACHE_DIR:-$HOME/.cache/gungye-wiki}"
      export UV_PROJECT_ENVIRONMENT="${UV_PROJECT_ENVIRONMENT:-$GUNGYE_WIKI_CACHE_DIR/homebrew-#{version}}"
      exec /bin/sh "#{libexec}/scripts/gye" "$@"
    SH
  end

  test do
    assert_match "Gungye Wiki 0.10.0", shell_output("#{bin}/gye --version")
  end
end
