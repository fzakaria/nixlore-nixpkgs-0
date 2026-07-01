From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux: 3.7 -> 3.7b
Date: Wed, 01 Jul 2026 20:15:48 +0000
Message-ID: <537538.c4859698889@nixpkgs.nixlore.dev>
In-Reply-To: <537538@nixpkgs.nixlore.dev>
References: <537538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537538#issuecomment-4859698889
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537538`
Commit: [`623fd183f6bcf342c0779017a59fb990b1792b26`](https://github.com/NixOS/nixpkgs/commit/623fd183f6bcf342c0779017a59fb990b1792b26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/623fd183f6bcf342c0779017a59fb990b1792b26..pull/537538/head))
Merge: [`b8dac53fa51d876dc7ff3a0dca22edf17a8277dd`](https://github.com/NixOS/nixpkgs/commit/b8dac53fa51d876dc7ff3a0dca22edf17a8277dd)

Triggered by @afh (16507)
Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/28542345912/attempts/1

---
### `x86_64-linux`
:x: 7 packages failed to build:

- arsenal
- python313Packages.libtmux
- python313Packages.presenterm-export
- python314Packages.libtmux
- python314Packages.presenterm-export
- tmuxPlugins.tmux-window-name
- tmuxp
:white_check_mark: 17 packages built:

- airgeddon
- byobu
- clerk
- germinal
- hollywood
- hostmux
- overmind
- skim
- smux
- tmpi
- tmux
- tmux-cssh
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxPlugins.search-panes
- vimPlugins.skim
- wemux

---
### `aarch64-linux`
:x: 7 packages failed to build:

- arsenal
- python313Packages.libtmux
- python313Packages.presenterm-export
- python314Packages.libtmux
- python314Packages.presenterm-export
- tmuxPlugins.tmux-window-name
- tmuxp
:white_check_mark: 17 packages built:

- airgeddon
- byobu
- clerk
- germinal
- hollywood
- hostmux
- overmind
- skim
- smux
- tmpi
- tmux
- tmux-cssh
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxPlugins.search-panes
- vimPlugins.skim
- wemux

---
### `x86_64-darwin` (sandbox = true)
:x: 7 packages failed to build:

- arsenal
- python313Packages.libtmux
- python313Packages.presenterm-export
- python314Packages.libtmux
- python314Packages.presenterm-export
- tmuxPlugins.tmux-window-name
- tmuxp
:white_check_mark: 13 packages built:

- byobu
- germinal
- hostmux
- overmind
- skim
- smux
- tmux
- tmux-cssh
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxPlugins.search-panes
- vimPlugins.skim
- wemux

---
### `aarch64-darwin` (sandbox = true)
:x: 7 packages failed to build:

- arsenal
- python313Packages.libtmux
- python313Packages.presenterm-export
- python314Packages.libtmux
- python314Packages.presenterm-export
- tmuxPlugins.tmux-window-name
- tmuxp
:white_check_mark: 13 packages built:

- byobu
- germinal
- hostmux
- overmind
- skim
- smux
- tmux
- tmux-cssh
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxPlugins.search-panes
- vimPlugins.skim
- wemux
