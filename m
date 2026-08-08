From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: 0.17.0-unstable-2025-11-19 -> 0.19.1 (migrating from yarn to pnpm)
Date: Sat, 08 Aug 2026 21:27:01 +0000
Message-ID: <550608.c5228249479@nixpkgs.nixlore.dev>
In-Reply-To: <550608@nixpkgs.nixlore.dev>
References: <550608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550608#issuecomment-5228249479
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#550608](https://github.com/NixOS/nixpkgs/pull/550608)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c3b2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c3b2c34e40b9c6d98791e1667b4b7d90a63cd79))

Command: `nixpkgs-review pr 550608`
Commit: [`9d998983b8f3244523be91d7a24c2a4a9ddfc559`](https://github.com/NixOS/nixpkgs/commit/9d998983b8f3244523be91d7a24c2a4a9ddfc559) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d998983b8f3244523be91d7a24c2a4a9ddfc559..pull/550608/head))
Merge: [`a30024c3d3b1ccdb142cfe0c1706ce9d12f3b53d`](https://github.com/NixOS/nixpkgs/commit/a30024c3d3b1ccdb142cfe0c1706ce9d12f3b53d)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31845990862/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/13mqffldbzb2gkn1106i6rgp89qb58ix-marktext-0.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/j9lg7khghz0ll60cs37rs7gb5k0l742k-marktext-0.19.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- marktext

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- marktext
