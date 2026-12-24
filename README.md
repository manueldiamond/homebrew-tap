# homebrew-tap

A Homebrew tap with one formula: `mm-tools`, which installs the `mmt` command, a terminal chat for the coding agents installed on your Mac. It finds Claude Code, Codex, OpenCode, Antigravity and Pi, and runs their threads from one place.

It needs an Apple Silicon Mac with macOS 15 or later. The agents are not included: install and sign in to at least one yourself.

## Install

```sh
brew install manueldiamond/tap/mm-tools
```

That one install has everything: the chat, its background server, the voice program and the command line.

## First start

```sh
mmt                  # open the chat; the first time it asks a few questions
mmt agents           # the agents it found
mmt new . "fix the tests"   # start an agent from the command line
mmt ls               # your chats
mmt help             # every command
```

`mmtools` and `mmcli` are other names for the same command.

The questions are how freely agents may work, whether you want voice (a download of about 1.2 GB, 1.7 GB on disk; off if you say no), starting at login, and which past Claude Code and Codex chats to bring in. `mmt setup` asks them again.

`mmt` starts a server in the background, which answers only on this Mac by default.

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
