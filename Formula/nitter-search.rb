class NitterSearch < Formula
  desc "Search public X/Twitter posts via Nitter with automatic mirror fallback"
  homepage "https://github.com/shivam2014/nitter-twitter-search"
  version "2.1.1"
  url "https://github.com/shivam2014/nitter-twitter-search/releases/download/v2.1.1/nitter_twitter_search-2.1.1.tar.gz"
  sha256 "531022d21f590b2fe16b6ba15c9e2dcd4ad2f543021d339449544eb6c036bcab"
  license "MIT"

  depends_on "python@3.12"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    system python, "-m", "venv", libexec/"venv"
    system libexec/"venv/bin/pip", "install", "--no-cache-dir", buildpath
    bin.install_symlink libexec/"venv/bin/nitter-search"
    bin.install_symlink libexec/"venv/bin/nitter-search-mcp"
  end

  def caveats
    <<~EOS
      Browser fallback uses Playwright Chromium or an installed Google Chrome.
      To install Playwright Chromium for this formula:
        "#{libexec}/venv/bin/playwright" install chromium
      Optional Camoufox support:
        "#{libexec}/venv/bin/pip" install camoufox && "#{libexec}/venv/bin/camoufox" fetch
    EOS
  end

  test do
    assert_match "nitter-search", shell_output("#{bin}/nitter-search --help")
    version_output = shell_output("#{libexec}/venv/bin/python -c 'import nitter_search; print(nitter_search.__version__)'")
    assert_match version.to_s, version_output
  end
end
