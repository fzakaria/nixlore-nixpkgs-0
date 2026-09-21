From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] podman: 5.8.6 -> 5.8.7
Date: Mon, 21 Sep 2026 23:56:40 +0000
Message-ID: <565668.c5769261416@nixpkgs.nixlore.dev>
In-Reply-To: <565668@nixpkgs.nixlore.dev>
References: <565668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565668#issuecomment-5769261416
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 565668`
Commit: [`b07ea88d19f6956d3a31207c4e76aefcede2f56b`](https://github.com/NixOS/nixpkgs/commit/b07ea88d19f6956d3a31207c4e76aefcede2f56b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b07ea88d19f6956d3a31207c4e76aefcede2f56b..pull/565668/head))
Merge: [`4caa5bf5f748aefb80a30797edc9e0abcce520c3`](https://github.com/NixOS/nixpkgs/commit/4caa5bf5f748aefb80a30797edc9e0abcce520c3)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/35666263614/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- glances
:white_check_mark: 11 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- apx
- apx-gui
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- snouty

---
### `aarch64-linux`
:x: 2 packages failed to build:

- glances
- snouty
:white_check_mark: 10 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- apx
- apx-gui
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 8 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- sh4d0wup
- snouty

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 9 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- snouty
