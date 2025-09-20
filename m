From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: 0.24.1 -> 0.25.0
Date: Sat, 20 Sep 2025 00:31:03 +0000
Message-ID: <444472.c3314293377@nixpkgs.nixlore.dev>
In-Reply-To: <444472@nixpkgs.nixlore.dev>
References: <444472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444472#issuecomment-3314293377
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444472`
Commit: [`8d9fb1bcc76e5d0986ce009b3cf05922a7c6da90`](https://github.com/NixOS/nixpkgs/commit/8d9fb1bcc76e5d0986ce009b3cf05922a7c6da90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d9fb1bcc76e5d0986ce009b3cf05922a7c6da90..pull/444472/head))
Merge: [`a4a3ea8b227ca09a4241ebfc3cc670bda5dfa8cf`](https://github.com/NixOS/nixpkgs/commit/a4a3ea8b227ca09a4241ebfc3cc670bda5dfa8cf)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17872606265

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444472-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1yxhq116fxwd1cbwvs46p7i50cjzyykj-xh-0.25.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444472-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d7135hdwpvrs0vgry4gsiajh7rvczaaq-xh-0.25.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444472-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sfvisqhasqzq1f0w45hkk0w9y3krqvv8-xh-0.25.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444472-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5m9bsilv9a99chv9jqr0h4sm5l2y11gq-xh-0.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xh

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xh
