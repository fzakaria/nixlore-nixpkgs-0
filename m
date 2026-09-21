From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 5.8.6 -> 5.8.7
Date: Mon, 21 Sep 2026 18:25:09 +0000
Message-ID: <565564.c5765439011@nixpkgs.nixlore.dev>
In-Reply-To: <565564@nixpkgs.nixlore.dev>
References: <565564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565564#issuecomment-5765439011
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 565564`
Commit: [`ff1ca372cd2408f946a54151a43d85487e712de3`](https://github.com/NixOS/nixpkgs/commit/ff1ca372cd2408f946a54151a43d85487e712de3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff1ca372cd2408f946a54151a43d85487e712de3..pull/565564/head))
Merge: [`bf1eb8d89e0399cb0e2cc5e6d465335c7b82dc0d`](https://github.com/NixOS/nixpkgs/commit/bf1eb8d89e0399cb0e2cc5e6d465335c7b82dc0d)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/35635583437/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- glances

  :white_check_mark: 12 packages built:

- apx
- ansible-builder
- apx-gui
- out-of-tree
- podman
- ansible-navigator
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- python313Packages.ansible-builder
- snouty
- podman-desktop

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- glances
- snouty

  :white_check_mark: 11 packages built:

- apx
- ansible-builder
- ansible-navigator
- out-of-tree
- podman
- apx-gui
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- python313Packages.ansible-builder
- podman-desktop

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
