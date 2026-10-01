From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zennotes-desktop: 2.57.0 -> 2.60.0, change app state to managed
Date: Thu, 01 Oct 2026 18:02:02 +0000
Message-ID: <566322.c5937393792@nixpkgs.nixlore.dev>
In-Reply-To: <566322@nixpkgs.nixlore.dev>
References: <566322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566322#issuecomment-5937393792
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#566322](https://github.com/NixOS/nixpkgs/pull/566322)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 566322`
Commit: [`a7d2958c7b44720b4c883e9292d696ee5aee6fb8`](https://github.com/NixOS/nixpkgs/commit/a7d2958c7b44720b4c883e9292d696ee5aee6fb8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7d2958c7b44720b4c883e9292d696ee5aee6fb8..pull/566322/head))
Merge: [`f363de455bd3d8e9aea3735e1dd453916799d4ca`](https://github.com/NixOS/nixpkgs/commit/f363de455bd3d8e9aea3735e1dd453916799d4ca)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/36902101038/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/hpd7kkaylf2yhzc2k7fmab9hgwgl0n1l-zennotes-desktop-2.60.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/dy350gbsm0sbf1jvjdhzhjf7ymwgzaxp-zennotes-desktop-2.60.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/98jmmd6wbizscyjsi8iw7j8i5vbiqv14-zennotes-desktop-2.60.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zennotes-desktop
