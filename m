From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokemmo: 34702 -> 34995
Date: Thu, 12 Nov 2026 08:07:05 +0000
Message-ID: <586827.c6818254424@nixpkgs.nixlore.dev>
In-Reply-To: <586827@nixpkgs.nixlore.dev>
References: <586827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586827#issuecomment-6818254424
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586827`
Commit: [`7e53ab5b722a1f55df0f83774ee6eccc5c361a0b`](https://github.com/NixOS/nixpkgs/commit/7e53ab5b722a1f55df0f83774ee6eccc5c361a0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e53ab5b722a1f55df0f83774ee6eccc5c361a0b..pull/586827/head))
Merge: [`f824790e5c7ab4469f806091ff62100ddca51178`](https://github.com/NixOS/nixpkgs/commit/f824790e5c7ab4469f806091ff62100ddca51178)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43179791888/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/miam9zdcvp4mgqmpd6jf0llkgx4qdlra-pokemmo-34995
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dn8l1a4kh0ipbksy1vbgwi6qhfxbk7vi-pokemmo-34995
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/11sv1fkwhw5r4qyjwbcgl2pbf8an7gx3-pokemmo-34995
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pokemmo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pokemmo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pokemmo
