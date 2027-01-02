# Hottub's Homebrew tap

What [Hottub](https://joinhottub.com) makes for your terminal, installed with [Homebrew](https://brew.sh).

## Heart

[Heart](https://heart.hottub.tech) is a language for music and small WebAssembly programs.

```sh
brew install joinhottub/tap/heart
```

Then:

```sh
heart new hello
cd hello
heart test
heart run
```

`heart run` prints `x..x..x.`, a rhythm called tresillo.

On a desktop, `heart setup` gives `.heart` files their icon, and `heart remove --yes` takes it back.

It brings along the compiler it was tried with, [Blood](https://github.com/anomalyco/blood) 0.0.30. Both come from their own
releases on GitHub, and Homebrew checks their SHA-256. `heart run` and `heart build` need a C compiler; `heart doctor` says
whether you have one.

On a Linux older than Ubuntu 24.04, Homebrew first fetches some base packages of its own, as it does for everything there. The line on
[Heart's page](https://github.com/joinhottub/heartlang#get-heart) is quicker in that case.

For a newer one: `brew upgrade heart`. To take it away: `brew uninstall heart`.

It runs on a Mac with Apple silicon and on Linux with an x86-64 or ARM processor. Heart is brand new and Blood is early
pre-alpha: play with it, but don't build on it yet.

Its source, its guide and a way without Homebrew: [joinhottub/heartlang](https://github.com/joinhottub/heartlang)

## Coming

Harmonic by Hottub, our web browser for the Mac: [harmonicbrowser.com](https://harmonicbrowser.com)
