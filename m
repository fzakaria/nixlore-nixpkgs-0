From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zennotes-desktop: 2.57.0 -> 2.60.0, change app state to managed
Date: Tue, 29 Sep 2026 19:06:29 +0000
Message-ID: <566322.c5896810250@nixpkgs.nixlore.dev>
In-Reply-To: <566322@nixpkgs.nixlore.dev>
References: <566322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566322#issuecomment-5896810250
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#566322](https://github.com/NixOS/nixpkgs/pull/566322)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 566322`
Commit: [`ba8cf9d347f5f830f4f554e73fc05ee0da030fb0`](https://github.com/NixOS/nixpkgs/commit/ba8cf9d347f5f830f4f554e73fc05ee0da030fb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba8cf9d347f5f830f4f554e73fc05ee0da030fb0..pull/566322/head))
Merge: [`0694c8edb4959c0729f0b1d088c8cbc587d1a7f0`](https://github.com/NixOS/nixpkgs/commit/0694c8edb4959c0729f0b1d088c8cbc587d1a7f0)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/36616101680/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/azvl8c705hn83z7227fi8217dzdjlapv-zennotes-desktop-2.58.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/2zybf4hyqnb2v681r5wisj3wysq68cgf-zennotes-desktop-2.58.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/g314vqk6bbz4i0xadrqrm8l6l91gcg3k-zennotes-desktop-2.58.0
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
