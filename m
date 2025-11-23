From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.heudiconv: 1.3.3 -> 1.3.4
Date: Sun, 23 Nov 2025 05:08:53 +0000
Message-ID: <464056.c3567490632@nixpkgs.nixlore.dev>
In-Reply-To: <464056@nixpkgs.nixlore.dev>
References: <464056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464056#issuecomment-3567490632
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464056`
Commit: [`3d7cefca12eacfe9085101ae2b46f02367e8ddda`](https://github.com/NixOS/nixpkgs/commit/3d7cefca12eacfe9085101ae2b46f02367e8ddda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d7cefca12eacfe9085101ae2b46f02367e8ddda..pull/464056/head))
Merge: [`fac83d5d29bfba635ce151dcd2609bbaf19d0422`](https://github.com/NixOS/nixpkgs/commit/fac83d5d29bfba635ce151dcd2609bbaf19d0422)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19606023696

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464056-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bywla8xggvl60phnmlbmkxr5kyyyhdiv-python3.12-heudiconv-1.3.4 \
  /nix/store/5fv8zbzc1y7s3sbnqs9zfzb4z5pnp5q7-python3.12-heudiconv-1.3.4-dist \
  /nix/store/fymw1hnvicn7by4zinfjnfngrv7br30h-python3.13-heudiconv-1.3.4 \
  /nix/store/3z0q03ra0cg5s4aqfw5rpmvby6q0sirl-python3.13-heudiconv-1.3.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464056-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ig0qz1h3b9vxzcmr6m0v9m1dpvyl7k2x-python3.12-heudiconv-1.3.4 \
  /nix/store/caw2679v97cms4z3jvirxn0j2ds5n8g2-python3.12-heudiconv-1.3.4-dist \
  /nix/store/2ac66jlhycsa1g91q4w6v4qjgpnh7hz3-python3.13-heudiconv-1.3.4 \
  /nix/store/x8bzrw6rkvg05dyjkcff79y6m1w1ldw2-python3.13-heudiconv-1.3.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
