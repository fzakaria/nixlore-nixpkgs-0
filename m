From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mask: 0.11.6 -> 0.11.7
Date: Sun, 18 Jan 2026 09:47:33 +0000
Message-ID: <479018.c3765113310@nixpkgs.nixlore.dev>
In-Reply-To: <479018@nixpkgs.nixlore.dev>
References: <479018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479018#issuecomment-3765113310
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479018`
Commit: [`5a56dad8f2d5cf318954d6c4ea661cc33bb4310d`](https://github.com/NixOS/nixpkgs/commit/5a56dad8f2d5cf318954d6c4ea661cc33bb4310d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a56dad8f2d5cf318954d6c4ea661cc33bb4310d..pull/479018/head))
Merge: [`89b486629c70e3c6af049407f223ff5f98b4f414`](https://github.com/NixOS/nixpkgs/commit/89b486629c70e3c6af049407f223ff5f98b4f414)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21109634573

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479018-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y7j1x23adz7dg3039x3v6iga2lj130vn-mask-0.11.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479018-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5skhdcmji1a42a3jy4628y057fh10rq7-mask-0.11.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479018-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kcdliw36hsd2qaiwi7bd2i4mmr7v3b7m-mask-0.11.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479018-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5z515p3659vmfn3vva7nvxix00mzy73z-mask-0.11.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mask

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mask

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mask

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mask
