# homebrew-tap

Homebrew tap for [Screenshot Studio](https://github.com/VitaliiDeveloper/Screenshot-Studio), an editor and CLI for creating product marketing screenshots with coding agents or by hand. Export for the web, App Store, Google Play and Microsoft Store.

```bash
brew install vitaliideveloper/tap/screenshot-studio
screenshots setup
```

Homebrew installs Node.js 24 and both packages, the CLI and the editor. `screenshots setup` downloads the Chromium build that exports use (about 300 MB, once).

Version 0.4.0 introduces the [Screenshot Studio Community License 1.0](https://github.com/VitaliiDeveloper/Screenshot-Studio/blob/v0.4.0/LICENSE). Individuals and companies of up to three people can use it for their own apps for free. Larger companies and client work require a paid business license.

To use an external coding agent, see the [optional skill setup](https://github.com/VitaliiDeveloper/Screenshot-Studio/blob/v0.4.0/docs/agents.md#work-with-your-own-agent). The skill works without MCP.

Update with `brew upgrade screenshot-studio`, remove with `brew uninstall screenshot-studio`.
