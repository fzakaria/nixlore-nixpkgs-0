From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 2.9.3 -> 2.9.4
Date: Wed, 12 Aug 2026 20:19:27 +0000
Message-ID: <552029.c5272343262@nixpkgs.nixlore.dev>
In-Reply-To: <552029@nixpkgs.nixlore.dev>
References: <552029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552029#issuecomment-5272343262
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#552029](https://github.com/NixOS/nixpkgs/pull/552029)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 552029`
Commit: [`f7003d522005dccc18c3e77a69c55e7350bc20aa`](https://github.com/NixOS/nixpkgs/commit/f7003d522005dccc18c3e77a69c55e7350bc20aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7003d522005dccc18c3e77a69c55e7350bc20aa..pull/552029/head))
Merge: [`03cdbbe14d5f6e93bc679d866013163c1e0243b5`](https://github.com/NixOS/nixpkgs/commit/03cdbbe14d5f6e93bc679d866013163c1e0243b5)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31636223400/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/0p4dw10k06yni4p3kqxg16vfp4h0jr3i-fluxcd-2.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/qqcj496d89jkv7w39py7q6filvqw1hkm-fluxcd-2.9.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/gk0gw5hww7ah2zq1n5akv5iraairz462-fluxcd-2.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fluxcd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fluxcd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fluxcd
