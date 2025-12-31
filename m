From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 13.0.0 -> 14.0.0
Date: Wed, 31 Dec 2025 13:18:43 +0000
Message-ID: <475492.c3702199591@nixpkgs.nixlore.dev>
In-Reply-To: <475492@nixpkgs.nixlore.dev>
References: <475492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475492#issuecomment-3702199591
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475492`
Commit: [`19825ee83fe50319f2dd099a3d6eb16abac65490`](https://github.com/NixOS/nixpkgs/commit/19825ee83fe50319f2dd099a3d6eb16abac65490) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19825ee83fe50319f2dd099a3d6eb16abac65490..pull/475492/head))
Merge: [`93517dd08e6165f562f5ad740b5f449727ab8251`](https://github.com/NixOS/nixpkgs/commit/93517dd08e6165f562f5ad740b5f449727ab8251)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20619642710

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475492-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nya6y1kv2ikd7xv20dbj9y0sga9hh8k3-tokei-14.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475492-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yqbiza6laq6gy25q507i30gqzirjfrab-tokei-14.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475492-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/683hsxnv0xpyrz0rzlwmxd0imry0cp1v-tokei-14.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tokei

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tokei
