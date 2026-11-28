From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: modernize
Date: Sat, 28 Nov 2026 23:34:08 +0000
Message-ID: <594715.c7247517799@nixpkgs.nixlore.dev>
In-Reply-To: <594715@nixpkgs.nixlore.dev>
References: <594715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594715#issuecomment-7247517799
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 594715`
Commit: [`1d5adebf2c020917d5f7c13431448bb8e26e0abf`](https://github.com/NixOS/nixpkgs/commit/1d5adebf2c020917d5f7c13431448bb8e26e0abf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d5adebf2c020917d5f7c13431448bb8e26e0abf..pull/594715/head))
Merge: [`47a367bac2f45eff87eefb58a3addbe55e7dcb60`](https://github.com/NixOS/nixpkgs/commit/47a367bac2f45eff87eefb58a3addbe55e7dcb60)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/46201484937/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7lrsaigccw6p63paf85viwa470d9j721-basalt-monado-0-unstable-2025-09-25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/rxq6w9dhbwqq2lp6j1bzy4by83xmnmk6-basalt-monado-0-unstable-2025-09-25
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- basalt-monado

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- basalt-monado

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
