# callmesangio/mise

A Homebrew tap that installs [mise][mise] from its **official release
binaries**, packaged as a cask. It works on macOS (Apple silicon and
Intel) and 64-bit Linux (ARM and x86).

## Why this tap exists

The mise docs [recommend the official binaries over the Homebrew
formula][homebrew-advice]:

> Homebrew builds mise from source with its own settings; the official
> binaries from [mise.run][mise-run] are faster and arrive sooner.

That leaves you choosing between upstream's advice and keeping mise under
your package manager. This tap removes the choice: the cask pulls the
prebuilt binary straight from the [GitHub release][releases]. It's the same
official build that `mise.run` installs, just from a different archive
format. You get the official binary *and* `brew upgrade`, `brew uninstall`,
and `Brewfile` support.

Shell completions and the `mise` manpage are installed along with the
binary.

## Install

```sh
brew install --cask callmesangio/mise/callmesangio-mise
```

Or tap first, trust the cask, then install:

```sh
brew tap callmesangio/mise
brew trust --cask callmesangio/mise/callmesangio-mise
brew install --cask callmesangio-mise
```

In a `Brewfile`:

```ruby
tap "callmesangio/mise"
cask "callmesangio/mise/callmesangio-mise", trusted: true
```

> [!IMPORTANT]
> This conflicts with the homebrew-core formula, since both provide
> `bin/mise`. If you already have it, remove it first:
>
> ```sh
> brew uninstall mise
> ```

## Upgrade

```sh
brew upgrade --cask callmesangio-mise
```

New mise releases are picked up automatically: a scheduled workflow runs
`brew livecheck` every six hours and commits the version and checksum bump.

## Uninstall

```sh
brew uninstall --cask callmesangio-mise
brew untap callmesangio/mise
```

To also remove the tools and data mise installed, see the [mise
docs][uninstalling].

[mise]: https://mise.jdx.dev/
[homebrew-advice]: https://mise.jdx.dev/installing-mise.html#homebrew
[mise-run]: https://mise.jdx.dev/installing-mise.html#mise-run
[uninstalling]: https://mise.jdx.dev/installing-mise.html#uninstalling
[releases]: https://github.com/jdx/mise/releases
