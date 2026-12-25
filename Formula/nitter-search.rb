class NitterSearch < Formula
  desc "Search public X/Twitter posts via Nitter with automatic mirror fallback"
  homepage "https://github.com/shivam2014/nitter-twitter-search"
  version "2.1.0"
  url "https://github.com/shivam2014/nitter-twitter-search/releases/download/v2.1.0/nitter_twitter_search-2.1.0.tar.gz"
  sha256 "5297f0fd5ea3c411f065398b0dc61325c220ce6314e08b1e3e610df97961b9ee"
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
