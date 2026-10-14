From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 5.8.8 -> 5.8.9
Date: Wed, 14 Oct 2026 17:12:15 +0000
Message-ID: <574021.c6173985656@nixpkgs.nixlore.dev>
In-Reply-To: <574021@nixpkgs.nixlore.dev>
References: <574021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574021#issuecomment-6173985656
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfc8b68`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfc8b68b8d5385e0d2a5c41c2cb91a9a6cb08a5a))

Command: `nixpkgs-review pr 574021`
Commit: [`071f0f5b556cc23eddf2792ad257e7c7c072bc1e`](https://github.com/NixOS/nixpkgs/commit/071f0f5b556cc23eddf2792ad257e7c7c072bc1e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/071f0f5b556cc23eddf2792ad257e7c7c072bc1e..pull/574021/head))
Merge: [`7a1714d7b14eff75439756c768c655f25bdecf65`](https://github.com/NixOS/nixpkgs/commit/7a1714d7b14eff75439756c768c655f25bdecf65)

Logs: https://github.com/Cleboost/nixpkgs-review-gha/actions/runs/38586577885/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- glances

  :white_check_mark: 12 packages built:

- apx
- ansible-builder
- apx-gui
- ansible-navigator
- podman
- python313Packages.ansible-builder
- python314Packages.ansible-builder
- out-of-tree
- ramalama
- sh4d0wup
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
- apx-gui
- podman
- out-of-tree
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
