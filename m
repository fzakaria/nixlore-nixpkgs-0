From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux: 3.6a -> 3.7
Date: Fri, 26 Jun 2026 22:22:15 +0000
Message-ID: <522296.c4813817515@nixpkgs.nixlore.dev>
In-Reply-To: <522296@nixpkgs.nixlore.dev>
References: <522296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522296#issuecomment-4813817515
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 522296`
Commit: [`8288c68ec70cb76b6de72bf4be5a7db0ba49c04d`](https://github.com/NixOS/nixpkgs/commit/8288c68ec70cb76b6de72bf4be5a7db0ba49c04d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8288c68ec70cb76b6de72bf4be5a7db0ba49c04d..pull/522296/head))
Merge: [`a44f475d9ebe0f2db967fc4426e4aaa00f7eda21`](https://github.com/NixOS/nixpkgs/commit/a44f475d9ebe0f2db967fc4426e4aaa00f7eda21)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/28266420447/attempts/1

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

  :white_check_mark: 16 packages built:

- airgeddon
- byobu
- clerk
- germinal
- hollywood
- hostmux
- overmind
- skim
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

  :white_check_mark: 16 packages built:

- airgeddon
- byobu
- clerk
- germinal
- hollywood
- hostmux
- overmind
- skim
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

  :white_check_mark: 12 packages built:

- byobu
- germinal
- hostmux
- overmind
- skim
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

  :white_check_mark: 12 packages built:

- byobu
- germinal
- hostmux
- overmind
- skim
- tmux
- tmux-cssh
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- tmuxPlugins.search-panes
- vimPlugins.skim
- wemux
