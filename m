From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: 0.14.0 -> 0.15.7
Date: Wed, 05 Aug 2026 22:56:13 +0000
Message-ID: <549694.c5198333588@nixpkgs.nixlore.dev>
In-Reply-To: <549694@nixpkgs.nixlore.dev>
References: <549694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549694#issuecomment-5198333588
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#549694](https://github.com/NixOS/nixpkgs/pull/549694)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549694`
Commit: [`05311a357fdaaefbe6a8f68d161dbf620e9606e3`](https://github.com/NixOS/nixpkgs/commit/05311a357fdaaefbe6a8f68d161dbf620e9606e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05311a357fdaaefbe6a8f68d161dbf620e9606e3..pull/549694/head))
Merge: [`f83746bbf441a9781d85b17c6f4ae51dbf39a153`](https://github.com/NixOS/nixpkgs/commit/f83746bbf441a9781d85b17c6f4ae51dbf39a153)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31053930364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/41982jln0yxi4mzs3lfr8pd0ff96v12i-dwarfs-0.15.6 \
  /nix/store/wqhj8vn07pa0zzd23bwqc994mp122sxr-gearlever-3.4.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/lhzq8jmi5ywl3rpzsfxrmvwwx5lgllzr-dwarfs-0.15.6 \
  /nix/store/fhsid396w53nb492f1y2crpphrfygb2x-gearlever-3.4.7
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- dwarfs
- gearlever

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- dwarfs
- gearlever
