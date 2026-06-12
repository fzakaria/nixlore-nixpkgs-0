From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: fix build failure
Date: Fri, 12 Jun 2026 22:49:05 +0000
Message-ID: <531166.c4696091766@nixpkgs.nixlore.dev>
In-Reply-To: <531166@nixpkgs.nixlore.dev>
References: <531166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531166#issuecomment-4696091766
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531166`
Commit: [`b527cf489200080c48dbc697589725c6b9214c6e`](https://github.com/NixOS/nixpkgs/commit/b527cf489200080c48dbc697589725c6b9214c6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b527cf489200080c48dbc697589725c6b9214c6e..pull/531166/head))
Merge: [`31f531401774302e75de15182ea8879cdc6b67a4`](https://github.com/NixOS/nixpkgs/commit/31f531401774302e75de15182ea8879cdc6b67a4)

Triggered by @FKouhai (24593008)
Logs: https://github.com/FKouhai/nixpkgs-review-gha/actions/runs/27444805218/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- pixinsight
:white_check_mark: 15 packages built:

- apkg
- apptainer
- apptainer-overriden-nixos
- autofs5
- fakeroot
- freeipa
- hylafaxplus
- python313Packages.sss
- python314Packages.sss
- singularity
- singularity-overriden-nixos
- sssd
- udocker
- virtualboxWithExtpack
- waydroid-helper

---
### `aarch64-linux`
:white_check_mark: 14 packages built:

- apkg
- apptainer
- apptainer-overriden-nixos
- autofs5
- fakeroot
- freeipa
- hylafaxplus
- python313Packages.sss
- python314Packages.sss
- singularity
- singularity-overriden-nixos
- sssd
- udocker
- waydroid-helper

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- apkg
- fakeroot

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- apkg
- fakeroot
