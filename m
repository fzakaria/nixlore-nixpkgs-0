From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clorinde: 1.0.1 -> 1.1.0
Date: Wed, 13 Aug 2025 10:01:10 +0000
Message-ID: <433334.c3183098295@nixpkgs.nixlore.dev>
In-Reply-To: <433334@nixpkgs.nixlore.dev>
References: <433334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433334#issuecomment-3183098295
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433334`
Commit: [`a52a73c7f2e272bb38e618bedc06bc7968f7e4a0`](https://github.com/NixOS/nixpkgs/commit/a52a73c7f2e272bb38e618bedc06bc7968f7e4a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a52a73c7f2e272bb38e618bedc06bc7968f7e4a0..pull/433334/head))
Merge: [`62fef8a8c73d739e396b7482da8efd46c073f0d1`](https://github.com/NixOS/nixpkgs/commit/62fef8a8c73d739e396b7482da8efd46c073f0d1)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16933593790

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433334-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r19vq6vcilknc7sv5lnli9c03f6s6n2w-clorinde-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433334-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5lfknh89mq5bw9maj2j5ywiv8q9x71ia-clorinde-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433334-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0x13fi6240ggjwlis3k97kcl20j8za9b-clorinde-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde
