From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scalene: 1.5.55 -> 2.1.4
Date: Wed, 18 Mar 2026 21:48:49 +0000
Message-ID: <501080.c4085774980@nixpkgs.nixlore.dev>
In-Reply-To: <501080@nixpkgs.nixlore.dev>
References: <501080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501080#issuecomment-4085774980
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501080`
Commit: [`8c05408962940c504c6406efe488c4c342662699`](https://github.com/NixOS/nixpkgs/commit/8c05408962940c504c6406efe488c4c342662699) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c05408962940c504c6406efe488c4c342662699..pull/501080/head))
Merge: [`ad0d4a3025b619448d7f9ff2f3d59bf9b91f037d`](https://github.com/NixOS/nixpkgs/commit/ad0d4a3025b619448d7f9ff2f3d59bf9b91f037d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23268607596

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501080-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5vwjmgf4rqqgz83yinqjlisa6bnalb2q-python3.14-scalene-2.1.4 \
  /nix/store/vcrilg8hahs48vmkbj8hc621xkznzvyh-python3.14-scalene-2.1.4-dist \
  /nix/store/k0962x1hs5d2sy73q56pwnwgr6cnzs7m-python3.13-scalene-2.1.4 \
  /nix/store/r7kmhhqkpgx2ln4mjn02bvdaaws2phba-python3.13-scalene-2.1.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- scalene (python313Packages.scalene)
- scalene.dist (python313Packages.scalene.dist)
- python314Packages.scalene
- python314Packages.scalene.dist

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
