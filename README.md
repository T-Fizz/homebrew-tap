# Homebrew Tap

Homebrew formulae for [Takumi](https://github.com/T-Fizz/takumi).

## Stable

```bash
brew install T-Fizz/tap/takumi
brew upgrade takumi
```

## Development

Homebrew builds the latest commit on `dev` with Go.

```bash
brew install --HEAD T-Fizz/tap/takumi
brew upgrade --fetch-HEAD takumi
```

Both use `takumi`. You can use `brew upgrade --fetch-HEAD takumi` on either channel. It checks for dev commits only if you installed with `--HEAD`.

To switch channels, run `brew uninstall takumi` and then the other install command. Check the active build with `takumi --version`.

If Homebrew reports an untrusted tap, review [the formula](Formula/takumi.rb) and run `brew trust --formula t-fizz/tap/takumi` if you trust it.
