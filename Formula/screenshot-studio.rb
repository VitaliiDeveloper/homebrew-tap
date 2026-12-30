class ScreenshotStudio < Formula
  include Language::Node::Shebang

  desc "Create product marketing screenshots for app stores and the web"
  homepage "https://github.com/VitaliiDeveloper/Screenshot-Studio"
  url "https://registry.npmjs.org/@screenshot-studio/cli/-/cli-0.4.0.tgz"
  sha256 "7b591a728e240186a13846f6871b48204045cb1af1d86fd4ccc8a332a0c11f64"
  license :cannot_represent # Screenshot Studio Community License 1.0

  depends_on "node@24"

  # The editor host is a separate package from 0.1.2; the CLI resolves it from the same node_modules.
  resource "editor" do
    url "https://registry.npmjs.org/@screenshot-studio/editor/-/editor-0.4.0.tgz"
    sha256 "3512e457bada10f88cb4300003d70b503be741574880cebd687beab53f1f807b"
  end

  def install
    system "npm", "install", *std_npm_args
    resource("editor").stage { system "npm", "install", *std_npm_args }
    rewrite_shebang detected_node_shebang, libexec/"lib/node_modules/@screenshot-studio/cli/dist/index.js"
    # The CLI's update notice suggests `npm install --global`, which does not upgrade a Homebrew install.
    libexec.glob("bin/*").each do |cmd|
      (bin/cmd.basename).write_env_script cmd, SCREENSHOTS_NO_UPDATE_CHECK: "1"
    end
  end

  def caveats
    <<~EOS
      Run `screenshots setup` once to download the Chromium build that exports use
      (about 300 MB, into Playwright's per-user cache).

      Optional Screenshot Studio skill for external coding agents
        npx skills add VitaliiDeveloper/Screenshot-Studio --skill screenshot-studio -g
      For MCP client setup, run screenshots mcp --help.
    EOS
  end

  test do
    assert_path_exists libexec/"lib/node_modules/@screenshot-studio/editor/runtime/web.zip"
    system bin/"screenshots", "init"
    assert_path_exists testpath/"app-store-screenshots.json"
    assert_match "No issues", shell_output("#{bin}/ss-studio check")
  end
end
