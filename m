From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-26.05] tmux: 3.7 -> 3.7b, tmuxp: 1.71.0 -> 1.73.0, python3Packages.libtmux: 0.59.0 -> 0.60.0
Date: Mon, 06 Jul 2026 20:10:34 +0000
Message-ID: <538510.c4897180753@nixpkgs.nixlore.dev>
In-Reply-To: <538510@nixpkgs.nixlore.dev>
References: <538510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538510#issuecomment-4897180753
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538510`
Commit: [`4a8380e85b01d06224b7a7acc14123d4d0c8e595`](https://github.com/NixOS/nixpkgs/commit/4a8380e85b01d06224b7a7acc14123d4d0c8e595) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a8380e85b01d06224b7a7acc14123d4d0c8e595..pull/538510/head))
Merge: [`cf7ad527a2397c9ec0b5cafd4a5d84c87e0e1a02`](https://github.com/NixOS/nixpkgs/commit/cf7ad527a2397c9ec0b5cafd4a5d84c87e0e1a02)

Triggered by @afh (16507)
Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/28721501431/attempts/3

---
### `aarch64-linux`
:x: 1 package failed to build:

- tmuxp
:white_check_mark: 20 packages built:

- airgeddon
- arsenal
- byobu
- clerk
- germinal
- hollywood
- hostmux
- overmind
- python313Packages.libtmux
- python313Packages.presenterm-export
- python314Packages.libtmux
- python314Packages.presenterm-export
- skim
- tmpi
- tmux
- tmux-cssh
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- vimPlugins.skim
- wemux

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- arsenal
- python313Packages.libtmux
- python313Packages.presenterm-export
- python314Packages.libtmux
- python314Packages.presenterm-export
- tmuxp
:white_check_mark: 11 packages built:

- byobu
- germinal
- hostmux
- overmind
- skim
- tmux
- tmux-cssh
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- vimPlugins.skim
- wemux

---
### `aarch64-darwin` (sandbox = true)
:x: 6 packages failed to build:

- arsenal
- python313Packages.libtmux
- python313Packages.presenterm-export
- python314Packages.libtmux
- python314Packages.presenterm-export
- tmuxp
:white_check_mark: 11 packages built:

- byobu
- germinal
- hostmux
- overmind
- skim
- tmux
- tmux-cssh
- tmuxPlugins.lazy-restore
- tmuxPlugins.pass
- vimPlugins.skim
- wemux
