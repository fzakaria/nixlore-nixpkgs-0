From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokapi: 2.1.0 -> 2.2.3
Date: Sat, 07 Mar 2026 17:25:08 +0000
Message-ID: <497563.c4016974094@nixpkgs.nixlore.dev>
In-Reply-To: <497563@nixpkgs.nixlore.dev>
References: <497563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497563#issuecomment-4016974094
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497563`
Commit: [`9a1d62eea1f4aaa9bf7500bbe1f5811e9da4a0b8`](https://github.com/NixOS/nixpkgs/commit/9a1d62eea1f4aaa9bf7500bbe1f5811e9da4a0b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a1d62eea1f4aaa9bf7500bbe1f5811e9da4a0b8..pull/497563/head))
Merge: [`6a1a35921e48f05161bb106a80253598d32b8188`](https://github.com/NixOS/nixpkgs/commit/6a1a35921e48f05161bb106a80253598d32b8188)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22803588654

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497563-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m1in8j3xzddm6n6l8q1klalizf1jmmlc-gokapi-2.2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497563-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r8b9dm873jpsd7vcr3jxar525a0yymv6-gokapi-2.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gokapi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gokapi
