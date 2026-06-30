From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "netavark: 1.17.2 -> 2.0.0"
Date: Tue, 30 Jun 2026 12:03:47 +0000
Message-ID: <537016.c4843181990@nixpkgs.nixlore.dev>
In-Reply-To: <537016@nixpkgs.nixlore.dev>
References: <537016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537016#issuecomment-4843181990
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 537016`
Commit: [`04cbd125326bad5943f8fbb4ef8ae5cb0a1e8811`](https://github.com/NixOS/nixpkgs/commit/04cbd125326bad5943f8fbb4ef8ae5cb0a1e8811) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04cbd125326bad5943f8fbb4ef8ae5cb0a1e8811..pull/537016/head))
Merge: [`a117793e280712cb57eab7fbc6f1261a3bf30f60`](https://github.com/NixOS/nixpkgs/commit/a117793e280712cb57eab7fbc6f1261a3bf30f60)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/28441685164/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- glances

  :white_check_mark: 14 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- apx
- apx-gui
- buildah
- krunvm
- netavark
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

  :white_check_mark: 13 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- apx
- apx-gui
- buildah
- krunvm
- netavark
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
