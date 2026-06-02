From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par-lang: 0-unstable-2026-05-23 -> 0-unstable-2026-06-01
Date: Tue, 02 Jun 2026 12:58:40 +0000
Message-ID: <527039.c4602611344@nixpkgs.nixlore.dev>
In-Reply-To: <527039@nixpkgs.nixlore.dev>
References: <527039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527039#issuecomment-4602611344
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f14a0cd`](https://github.com/Defelo/nixpkgs-review-gha/commit/f14a0cd3c4add9b58550ce78a172ee2a79ec414b))

Command: `nixpkgs-review pr 527039`
Commit: [`c16f99a4d55662447b8e6ca911e087570538769a`](https://github.com/NixOS/nixpkgs/commit/c16f99a4d55662447b8e6ca911e087570538769a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c16f99a4d55662447b8e6ca911e087570538769a..pull/527039/head))
Merge: [`b142f96d37174d3cfb19f9fe53d9d2f67b16af88`](https://github.com/NixOS/nixpkgs/commit/b142f96d37174d3cfb19f9fe53d9d2f67b16af88)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26821033909

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z1gzbbh5pmr2ijayldqdfyrwnsncsxbr-par-lang-0-unstable-2026-06-01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mp8mrcd1066qa1pn8cpi12pihq5pmq1k-par-lang-0-unstable-2026-06-01
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l46v9qxhhsq3vrpvkr4hdgxj48jf2lvs-par-lang-0-unstable-2026-06-01
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- par-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- par-lang

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- par-lang
