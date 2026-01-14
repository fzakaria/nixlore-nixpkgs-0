From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamrs-pro: 2.45.0 -> 2.47.0
Date: Wed, 14 Jan 2026 16:39:44 +0000
Message-ID: <479938.c3750461665@nixpkgs.nixlore.dev>
In-Reply-To: <479938@nixpkgs.nixlore.dev>
References: <479938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479938#issuecomment-3750461665
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479938`
Commit: [`ad62650391094f93b9cbe6d3d660ee0d2ddcc898`](https://github.com/NixOS/nixpkgs/commit/ad62650391094f93b9cbe6d3d660ee0d2ddcc898) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad62650391094f93b9cbe6d3d660ee0d2ddcc898..pull/479938/head))
Merge: [`41218d6acc563767d89aaad342a4113ec699e92b`](https://github.com/NixOS/nixpkgs/commit/41218d6acc563767d89aaad342a4113ec699e92b)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/21001554935

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479938-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m3wxy9jmv3acsk21k5q83w2fkmsxrns5-hamrs-pro-2.47.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479938-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/krcgjxm3vmrbbsk4pfxf0if5z4lc8wzm-hamrs-pro-2.47.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479938-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/l51ffvn309r36g3wcfwi5xvkq0l49z08-hamrs-pro-2.47.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479938-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9zma40bdspmrib74vns2q1fs1p1kb6hs-hamrs-pro-2.47.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hamrs-pro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hamrs-pro

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hamrs-pro

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hamrs-pro
