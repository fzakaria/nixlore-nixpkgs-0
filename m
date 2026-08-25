From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zennotes-desktop: 2.36.0 -> 2.39.0
Date: Tue, 25 Aug 2026 18:43:48 +0000
Message-ID: <556176.c5415076301@nixpkgs.nixlore.dev>
In-Reply-To: <556176@nixpkgs.nixlore.dev>
References: <556176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556176#issuecomment-5415076301
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#556176](https://github.com/NixOS/nixpkgs/pull/556176)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b38d73c`](https://github.com/Defelo/nixpkgs-review-gha/commit/b38d73c4d81c470e3a08c805a2fc8bfc145c6257))

Command: `nixpkgs-review pr 556176`
Commit: [`f989e1d1fbc5cfab25897a36b5490e73ada38ed6`](https://github.com/NixOS/nixpkgs/commit/f989e1d1fbc5cfab25897a36b5490e73ada38ed6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f989e1d1fbc5cfab25897a36b5490e73ada38ed6..pull/556176/head))
Merge: [`3104917b635d5342dcbde7461ba1ca19b33fc0e3`](https://github.com/NixOS/nixpkgs/commit/3104917b635d5342dcbde7461ba1ca19b33fc0e3)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32884713557/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/khh353qvm902lbkgxsll43azp4gl2mcd-zennotes-desktop-2.38.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/6qabsxypfqqlqigp9hxqci0z1gfyladd-zennotes-desktop-2.38.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/fs7nmk2bpfjx4c18xzi0dxhwvl369r42-zennotes-desktop-2.38.0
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
