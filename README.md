# melonswork's Homebrew tap

[Homebrew](https://brew.sh) formulae for melonswork's projects.

| formula | what it is |
|---|---|
| [`meltty`](Formula/meltty.rb) | [meltty](https://github.com/melonswork/meltty), a GPU-accelerated terminal emulator for macOS and Linux (the formula is macOS only) |

## Install

Homebrew loads formulae only from taps you trust:

```sh
brew tap melonswork/tap
brew trust --tap melonswork/tap
brew install melonswork/tap/meltty
```

The formulae build from source, with Homebrew's own toolchains, so the
first install takes a few minutes. `brew upgrade` builds newer releases;
`brew install --HEAD melonswork/tap/meltty` builds the `main` branch.
