# homebrew-tap

A Homebrew tap with one formula: `mm-tools`, which installs the `mmt` command, a terminal chat for the coding agents installed on your Mac. It finds Claude Code, Codex, OpenCode, Antigravity and Pi, and runs their threads from one place.

It needs an Apple Silicon Mac with macOS 15 or later. The agents are not included: install and sign in to at least one yourself.

## Install

```sh
brew install manueldiamond/tap/mm-tools
```

## First start

```sh
mmt                  # open the chat
mmt agents           # the agents it found
mmt service install  # start it at login
mmt help             # every command
```

`mmt` starts a server in the background, which answers only on this Mac by default.

The first start also downloads the voice models in the background, whether or not you use voice: about 1.2 GB, 1.7 GB on disk. To skip them, put this line in `~/.local/share/mmtools-suite/config.toml` before the first start. Voice stays off until you remove it.

```toml
voice_worker = "off"
```

## Update

```sh
mmt update
```

This upgrades the Homebrew copy, then restarts the server on the new version once no agent is working.

## Uninstall

```sh
mmt service remove   # if you installed the service
mmt down             # if you did not
brew uninstall mm-tools
```

Your threads, settings and voice models stay in `~/.local/share/mmtools-suite`. Delete that folder to remove them too.

## Source

The source of `mmt` is not public. This repository holds the formula, and its releases hold the built programs. The licences of the open source software inside are in `THIRD-PARTY-NOTICES`, installed with it:

```sh
less "$(brew --prefix mm-tools)/THIRD-PARTY-NOTICES"
```
