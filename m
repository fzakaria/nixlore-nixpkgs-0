From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.buildRustPackage: miscelaneous modernization to unify `unpackPhase` and `cargoDeps.unpackPhase`
Date: Wed, 20 Aug 2025 19:30:29 +0000
Message-ID: <435278.c3207798020@nixpkgs.nixlore.dev>
In-Reply-To: <435278@nixpkgs.nixlore.dev>
References: <435278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435278#issuecomment-3207798020
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package nnd --package scuba --package libchewing --package uwc`
Commit: `8613150cc4e1987e70fae2c04efa922edb1df2c8`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- libchewing
- nnd
- scuba
- scuba.dist (scuba.dist.dist)
- uwc

> [!NOTE]
> The above `nixpkgs-review` `--branch` is set to `nixos-unstable` (which is the before the merge base of `master` and `staging`) to reduce rebuilds.
