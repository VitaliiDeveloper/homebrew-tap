class ScreenshotStudio < Formula
  include Language::Node::Shebang

  desc "Local editor and CLI for App Store, Google Play and Microsoft Store screenshots"
  homepage "https://github.com/VitaliiDeveloper/Screenshot-Studio"
  url "https://registry.npmjs.org/@screenshot-studio/cli/-/cli-0.3.1.tgz"
  sha256 "1aa34a3af1f82df17eb56385e0b9bbf6ff436786f01065d0e5894d8d51b60b18"
  license "Apache-2.0"

  depends_on "node@24"

  # The editor host is a separate package from 0.1.2; the CLI resolves it from the same node_modules.
  resource "editor" do
    url "https://registry.npmjs.org/@screenshot-studio/editor/-/editor-0.3.1.tgz"
    sha256 "d81d1f7b490230c8fed2455e683ac984647b78b3507a70fbb4dddae94d77099e"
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
    EOS
  end

  test do
    assert_path_exists libexec/"lib/node_modules/@screenshot-studio/editor/runtime/web.zip"
    system bin/"screenshots", "init"
    assert_path_exists testpath/"app-store-screenshots.json"
    assert_match "No issues", shell_output("#{bin}/ss-studio check")
  end
end
