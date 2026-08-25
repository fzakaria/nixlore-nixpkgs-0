From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openscreen: 1.4.0 -> 1.5.0, bump electron to 42
Date: Tue, 25 Aug 2026 13:52:16 +0000
Message-ID: <556241.c5411399192@nixpkgs.nixlore.dev>
In-Reply-To: <556241@nixpkgs.nixlore.dev>
References: <556241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556241#issuecomment-5411399192
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#556241](https://github.com/NixOS/nixpkgs/pull/556241)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b38d73c`](https://github.com/Defelo/nixpkgs-review-gha/commit/b38d73c4d81c470e3a08c805a2fc8bfc145c6257))

Command: `nixpkgs-review pr 556241`
Commit: [`844b48a93faf259f7da62defa3d3f6c406b55c36`](https://github.com/NixOS/nixpkgs/commit/844b48a93faf259f7da62defa3d3f6c406b55c36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/844b48a93faf259f7da62defa3d3f6c406b55c36..pull/556241/head))
Merge: [`b1c800f0445ac162110fdcbf1ef1b8b397b1a7a0`](https://github.com/NixOS/nixpkgs/commit/b1c800f0445ac162110fdcbf1ef1b8b397b1a7a0)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32855343736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/mf67ljkr6n6hdxxcn9435qdsdvi68yrg-openscreen-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/xzf5nha1iqzah31y9gs0m81bdz9aa65z-openscreen-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/ski24x6mai92ryjjjaxvzl3i9hv67m8n-openscreen-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openscreen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openscreen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openscreen
