From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Fri, 25 Sep 2026 20:09:25 +0000
Message-ID: <566901.c5838850364@nixpkgs.nixlore.dev>
In-Reply-To: <566901@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#issuecomment-5838850364
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 566901`
Commit: [`15f36157f29f721e89e40fbc4dd452c7834bf018`](https://github.com/NixOS/nixpkgs/commit/15f36157f29f721e89e40fbc4dd452c7834bf018) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15f36157f29f721e89e40fbc4dd452c7834bf018..pull/566901/head))
Merge: [`391cb5e6b59df796589a145c9ff5e58001605c62`](https://github.com/NixOS/nixpkgs/commit/391cb5e6b59df796589a145c9ff5e58001605c62)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/36173065548/attempts/2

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
- podman-desktop
- ramalama
- snouty
- sh4d0wup
- python313Packages.ansible-builder

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- glances
- snouty

  :white_check_mark: 15 packages built:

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
- python313Packages.ansible-builder
- podman-desktop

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
