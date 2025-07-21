From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.7.13 -> 2025.7.19
Date: Mon, 21 Jul 2025 12:35:23 +0000
Message-ID: <427128.c3096566963@nixpkgs.nixlore.dev>
In-Reply-To: <427128@nixpkgs.nixlore.dev>
References: <427128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427128#issuecomment-3096566963
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427128`
Commit: [`27169543e20b9e9454c323f0a2b13cfb872c0347`](https://github.com/NixOS/nixpkgs/commit/27169543e20b9e9454c323f0a2b13cfb872c0347) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27169543e20b9e9454c323f0a2b13cfb872c0347..pull/427128/head))
Merge: [`4762c1a2f609c026ae5e217a2475ce5c64ac4b1e`](https://github.com/NixOS/nixpkgs/commit/4762c1a2f609c026ae5e217a2475ce5c64ac4b1e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16416868655

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427128-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gmw2ic0mviqb8s6p3wgazjd5vd8m04f7-olivetin-2025.7.19
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427128-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rirl31p7a10l0x39zxmlpa1v99rg6bsf-olivetin-2025.7.19
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427128-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p5v60y90pvd95xirx6c2kh9fc8qvml4l-olivetin-2025.7.19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olivetin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin
