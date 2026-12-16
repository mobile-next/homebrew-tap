# Homebrew tap of Mobile Next

```sh
brew install mobile-next/tap/mobilenext
```

This installs [mobilenext](https://github.com/mobile-next/mobilenext-cli), the command line for the
[Mobile Next](https://mobilenext.ai) cloud, on macOS and Linux. Upgrade it with
`brew upgrade mobilenext`.

The formula is written by `update.sh`. A workflow runs it every hour, and pushes the formula of a new
release once it installs and passes its test. To not wait for it:

```sh
gh workflow run update.yml -R mobile-next/homebrew-tap
```
