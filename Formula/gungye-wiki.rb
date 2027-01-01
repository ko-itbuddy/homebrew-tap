class GungyeWiki < Formula
  desc "Knowledge base with checked sources"
  homepage "https://github.com/ko-itbuddy/gungye-wiki"
  url "https://github.com/ko-itbuddy/gungye-wiki/releases/download/v0.10.2/gungye-wiki-0.10.2.tar.gz"
  sha256 "97851220a9ee900d49c1ebef573de629bbe3432c74f0023e9bcfe3ffd15e6957"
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
    assert_match "Gungye Wiki 0.10.2", shell_output("#{bin}/gye --version")
  end
end
