class ScreenshotStudio < Formula
  include Language::Node::Shebang

  desc "Local editor and CLI for App Store, Google Play and Microsoft Store screenshots"
  homepage "https://github.com/VitaliiDeveloper/Screenshot-Studio"
  url "https://registry.npmjs.org/@screenshot-studio/cli/-/cli-0.2.0.tgz"
  sha256 "e6928639e7cf0a77b592d93ec41982dc1538d638b1e88e9246ee757a6155ef97"
  license "Apache-2.0"

  depends_on "node@24"

  # The editor host is a separate package from 0.1.2; the CLI resolves it from the same node_modules.
  resource "editor" do
    url "https://registry.npmjs.org/@screenshot-studio/editor/-/editor-0.2.0.tgz"
    sha256 "86d0cb34d6790bc8a16b899c0f6e79fe2eae70be384ba32233e061ae8f5bbcda"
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
