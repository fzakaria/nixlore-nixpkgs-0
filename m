From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nixpkgs-updaters-library: 3.0.0 -> 3.1.1
Date: Mon, 19 Jan 2026 20:00:21 +0000
Message-ID: <481733.c3769929788@nixpkgs.nixlore.dev>
In-Reply-To: <481733@nixpkgs.nixlore.dev>
References: <481733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481733#issuecomment-3769929788
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No regressions, 3.14 is broken because of a dependency

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481733`
Commit: `fbd49e351ac2e76fce71a1c20e3e40e42a8b3707`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

  :white_check_mark: 2 packages built:

- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

  :white_check_mark: 2 packages built:

- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

  :white_check_mark: 2 packages built:

- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python314Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library.dist

  :white_check_mark: 2 packages built:

- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
