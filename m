From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] podman: fix cross compilation build
Date: Wed, 07 Jan 2026 20:29:10 +0000
Message-ID: <471246.c3720655024@nixpkgs.nixlore.dev>
In-Reply-To: <471246@nixpkgs.nixlore.dev>
References: <471246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471246#issuecomment-3720655024
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471246`
Commit: [`bef413e7d1d7079eb009bdea60ad97a3d120d4e3`](https://github.com/NixOS/nixpkgs/commit/bef413e7d1d7079eb009bdea60ad97a3d120d4e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bef413e7d1d7079eb009bdea60ad97a3d120d4e3..pull/471246/head))
Merge: [`ee4fe46d53007702bf4c6920be801a29a503585c`](https://github.com/NixOS/nixpkgs/commit/ee4fe46d53007702bf4c6920be801a29a503585c)

Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/20794504699

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- out-of-tree
- podman
- podman-desktop
- podman.man
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- out-of-tree
- podman
- podman-desktop
- podman.man
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 13 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- out-of-tree
- podman
- podman-desktop
- podman.man
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 13 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- out-of-tree
- podman
- podman-desktop
- podman.man
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup
