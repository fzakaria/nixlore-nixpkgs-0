From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 05 Oct 2026 17:45:07 +0000
Message-ID: <566901.c5999898461@nixpkgs.nixlore.dev>
In-Reply-To: <566901@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#issuecomment-5999898461
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 566901`
Commit: [`72c94045e8ef872c97fc1d220f5873e8c85f7ccf`](https://github.com/NixOS/nixpkgs/commit/72c94045e8ef872c97fc1d220f5873e8c85f7ccf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72c94045e8ef872c97fc1d220f5873e8c85f7ccf..pull/566901/head))
Merge: [`f6e4ecfc390004d98fee0be76acb2816f28a4343`](https://github.com/NixOS/nixpkgs/commit/f6e4ecfc390004d98fee0be76acb2816f28a4343)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/37347357431/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- glances

  :white_check_mark: 16 packages built:

- ansible-builder
- apx-gui
- buildah
- containers-shortnames
- krunvm
- netavark
- apx
- podman
- out-of-tree
- ansible-navigator
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- snouty
- podman-desktop
- python313Packages.ansible-builder

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- glances
- ramalama
- snouty
- podman-desktop

  :white_check_mark: 13 packages built:

- ansible-builder
- apx-gui
- buildah
- containers-shortnames
- krunvm
- netavark
- apx
- podman
- ansible-navigator
- out-of-tree
- python314Packages.ansible-builder
- sh4d0wup
- python313Packages.ansible-builder

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 11 packages built:

- ansible-builder
- ansible-navigator
- containers-shortnames
- out-of-tree
- podman
- podman-desktop
- python313Packages.ansible-builder
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- snouty
