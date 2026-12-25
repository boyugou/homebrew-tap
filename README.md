# Homebrew tap

## Lorvex

[Lorvex](https://lorvex.app/) puts tasks, calendar events, habits and daily reviews together.
It works offline on Apple silicon Macs running macOS 15 or later. iCloud sync is optional.

```sh
brew install --cask boyugou/tap/lorvex
```

The cask installs the signed and notarized app from [Lorvex releases](https://github.com/boyugou/lorvex/releases).
[Report a Lorvex issue](https://github.com/boyugou/lorvex/issues).

## Hi Markdown

[Hi Markdown](https://boyugou.github.io/HiMarkdown/) is a Markdown editor where you edit directly on the formatted page.
Your documents stay ordinary Markdown files. It runs on Apple silicon Macs with macOS 15 or later.

```sh
brew install --cask boyugou/tap/hi-markdown
```

The cask installs the signed and notarized app from [Hi Markdown releases](https://github.com/boyugou/HiMarkdown/releases).
[Report a Hi Markdown issue](https://github.com/boyugou/HiMarkdown/issues).

## Diufang

[Diufang](https://boyugou.github.io/diufang/en/) is a traditional board game from Guanzhong.
Play offline against the computer or invite a friend. It runs on Intel and Apple silicon Macs with macOS 12 or later.

```sh
brew install --cask boyugou/tap/diufang
```

The cask installs the signed and notarized app from [Diufang releases](https://github.com/boyugou/diufang/releases).
[Report a Diufang issue](https://github.com/boyugou/diufang/issues).

## Right Here

[Right Here](https://github.com/boyugou/right-here) sends a folder or a Finder selection to terminals, editors and AI agents. It needs
a Mac with Apple silicon and macOS 26 or later.

```sh
brew install --cask boyugou/tap/right-here    # the app: the Finder menu, the setup window and rh
brew install boyugou/tap/rh                   # only the rh command-line tool, built from source (needs Xcode 26)
```

Install one of the two: the app already puts its `rh` in Homebrew's `bin`. With the formula installed first, the cask leaves
the formula's `rh` in place; the other way round, the formula cannot link its `rh`.

Then open Right Here and press **Set Up**, or run `rh setup`.

The cask and the formula here are copies. Their source is [`packaging/homebrew`](https://github.com/boyugou/right-here/tree/main/packaging/homebrew)
in the main repository, and each release copies them here. Report problems there.

Licensed under the Apache License 2.0, as Right Here is.
