From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] smtp4dev: 3.9.0 -> 3.10.2
Date: Sun, 28 Sep 2025 11:12:12 +0000
Message-ID: <446884.c3342952266@nixpkgs.nixlore.dev>
In-Reply-To: <446884@nixpkgs.nixlore.dev>
References: <446884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446884#issuecomment-3342952266
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446884`
Commit: [`8a3fea6e876f9f336e086f158926650cf3fd7666`](https://github.com/NixOS/nixpkgs/commit/8a3fea6e876f9f336e086f158926650cf3fd7666) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a3fea6e876f9f336e086f158926650cf3fd7666..pull/446884/head))
Merge: [`5a2ee6554e40a4b5c23635d2d606f9e81aa07f24`](https://github.com/NixOS/nixpkgs/commit/5a2ee6554e40a4b5c23635d2d606f9e81aa07f24)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18073301338

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446884-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/51rrrvda8x2sqsi2s49wffd3fxrk80nb-smtp4dev-3.10.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-446884-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/giz07dqgcw5hzbv0pq1iaip70m4bz9zz-smtp4dev-3.10.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-446884-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/756j88alyjj692i2rcl47lvgwf2h1s0h-smtp4dev-3.10.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-446884-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/69awg14gk15r4bk32qk8ck2gxq2l9dqi-smtp4dev-3.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev
