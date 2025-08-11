From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumo: 1.23.1 -> 1.24.0
Date: Mon, 11 Aug 2025 23:54:13 +0000
Message-ID: <432219.c3177230570@nixpkgs.nixlore.dev>
In-Reply-To: <432219@nixpkgs.nixlore.dev>
References: <432219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432219#issuecomment-3177230570
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432219`
Commit: [`1e0ad60de8b9e9cbb5c6042161ce68b3efc705f8`](https://github.com/NixOS/nixpkgs/commit/1e0ad60de8b9e9cbb5c6042161ce68b3efc705f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e0ad60de8b9e9cbb5c6042161ce68b3efc705f8..pull/432219/head))
Merge: [`d0db2d6cb48e2598cbe133511f6cbe47aadaabce`](https://github.com/NixOS/nixpkgs/commit/d0db2d6cb48e2598cbe133511f6cbe47aadaabce)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16894546318

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432219-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bj2bkiky6zxwy9vnfrr793na7m1k5n9j-sumo-1.24.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432219-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q4g50jf3yhhwbq51226zwixbc5lr1kdq-sumo-1.24.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sumo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sumo
