class ScreenshotStudio < Formula
  include Language::Node::Shebang

  desc "Local editor and CLI for App Store, Google Play and Microsoft Store screenshots"
  homepage "https://github.com/VitaliiDeveloper/Screenshot-Studio"
  url "https://registry.npmjs.org/@screenshot-studio/cli/-/cli-0.1.0.tgz"
  sha256 "e2a9801c8e39c40e3eecebd5ae6961da2a1256ce2b30ccd9e1c66d55e9ed56f0"
  license "Apache-2.0"

  depends_on "node@24"

  def install
    system "npm", "install", *std_npm_args
    rewrite_shebang detected_node_shebang, libexec/"lib/node_modules/@screenshot-studio/cli/dist/index.js"
    # The CLI's update notice suggests `npm install --global`, which does not upgrade a Homebrew install.
    libexec.glob("bin/*").each do |cmd|
      (bin/cmd.basename).write_env_script cmd, SCREENSHOTS_NO_UPDATE_CHECK: "1"
    end
  end

  def caveats
    <<~EOS
      Run `screenshots setup` once to download the Chromium build that exports use
      (about 550 MB, into Playwright's per-user cache).
    EOS
  end

  test do
    system bin/"screenshots", "init"
    assert_path_exists testpath/"app-store-screenshots.json"
    assert_match "No issues", shell_output("#{bin}/ss-studio check")
  end
end
