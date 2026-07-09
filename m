From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] podman: 5.8.2 -> 5.8.4
Date: Thu, 09 Jul 2026 15:20:15 +0000
Message-ID: <536367.c4926710390@nixpkgs.nixlore.dev>
In-Reply-To: <536367@nixpkgs.nixlore.dev>
References: <536367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536367#issuecomment-4926710390
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 536367`
Commit: [`081b0ae6ff23ba4033cd6c9392128c710c9201cd`](https://github.com/NixOS/nixpkgs/commit/081b0ae6ff23ba4033cd6c9392128c710c9201cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/081b0ae6ff23ba4033cd6c9392128c710c9201cd..pull/536367/head))
Merge: [`ce960325c4512eeecbcd744139a4cafbbf8e0761`](https://github.com/NixOS/nixpkgs/commit/ce960325c4512eeecbcd744139a4cafbbf8e0761)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/29027501311/attempts/1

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
