From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 5.8.7 -> 5.8.8
Date: Sat, 03 Oct 2026 18:55:43 +0000
Message-ID: <569903.c5972420198@nixpkgs.nixlore.dev>
In-Reply-To: <569903@nixpkgs.nixlore.dev>
References: <569903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569903#issuecomment-5972420198
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569903`
Commit: [`790be6af31aa795a8e861f6c25af181d53df72d2`](https://github.com/NixOS/nixpkgs/commit/790be6af31aa795a8e861f6c25af181d53df72d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/790be6af31aa795a8e861f6c25af181d53df72d2..pull/569903/head))
Merge: [`5432ee02b50c2933eaa3f8befd8fbeb88669d374`](https://github.com/NixOS/nixpkgs/commit/5432ee02b50c2933eaa3f8befd8fbeb88669d374)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/37142920704/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- glances

  :white_check_mark: 12 packages built:

- apx
- ansible-builder
- ansible-navigator
- apx-gui
- podman
- out-of-tree
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- snouty
- python313Packages.ansible-builder
- podman-desktop

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- glances
- snouty
- ramalama
- podman-desktop

  :white_check_mark: 9 packages built:

- apx
- ansible-builder
- apx-gui
- ansible-navigator
- podman
- out-of-tree
- python313Packages.ansible-builder
- python314Packages.ansible-builder
- sh4d0wup

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- ansible-builder
- ansible-navigator
- out-of-tree
- podman
- podman-desktop
- python313Packages.ansible-builder
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- snouty
