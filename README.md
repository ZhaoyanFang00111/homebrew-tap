# Keyboard Wrapped for Homebrew

Install the offline macOS menu bar app and CLI from [Keyboard Wrapped](https://github.com/ZhaoyanFang00111/Keyboard-Wrapped).

```sh
brew tap ZhaoyanFang00111/tap
brew trust --formula ZhaoyanFang00111/tap/keyboard-wrapped
brew install ZhaoyanFang00111/tap/keyboard-wrapped
keyboard-wrapped-app
```

Requires macOS 13 or later and Apple Command Line Tools. Homebrew installs Rust as a build dependency. The app builds locally with an ad hoc signature. It is not notarized. Recording requires explicit Input Monitoring permission. Quit and disable Open at Login before upgrades or uninstalling. Recheck permissions after upgrading.

Run `brew test ZhaoyanFang00111/tap/keyboard-wrapped` for an offline demo and signature check. Uninstall using `brew uninstall keyboard-wrapped`. This keeps your local counts and reports.
