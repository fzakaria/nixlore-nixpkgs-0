From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par-lang: init at 0-unstable-2025-11-20
Date: Sat, 22 Nov 2025 23:51:57 +0000
Message-ID: <464135.c3567159239@nixpkgs.nixlore.dev>
In-Reply-To: <464135@nixpkgs.nixlore.dev>
References: <464135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464135#issuecomment-3567159239
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464135`
Commit: [`38d38eb9e02633196ee0c8fe0cdc24d13385300b`](https://github.com/NixOS/nixpkgs/commit/38d38eb9e02633196ee0c8fe0cdc24d13385300b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38d38eb9e02633196ee0c8fe0cdc24d13385300b..pull/464135/head))
Merge: [`89257da4ca9d3a6de7aa4667d9b8166b94e33e7b`](https://github.com/NixOS/nixpkgs/commit/89257da4ca9d3a6de7aa4667d9b8166b94e33e7b)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19602767948

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464135-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/28mgcwc7ci8hrcylf4fg0kh7qcjvpam9-par-lang-0-unstable-2025-11-20
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464135-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rchb8wq8nypjjb6apykh411p28l3rnb1-par-lang-0-unstable-2025-11-20
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464135-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k4fq1z1waj4jh7pjnm1ikcshkwczsfb0-par-lang-0-unstable-2025-11-20
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464135-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8jabrld3i37vblzc51r7afabn2rnvf01-par-lang-0-unstable-2025-11-20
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- par-lang

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- par-lang
