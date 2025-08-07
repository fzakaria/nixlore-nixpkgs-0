From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.17.0-dev.1 -> 0.17.0-dev.2
Date: Thu, 07 Aug 2025 13:52:56 +0000
Message-ID: <431634.c3164298843@nixpkgs.nixlore.dev>
In-Reply-To: <431634@nixpkgs.nixlore.dev>
References: <431634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431634#issuecomment-3164298843
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431634`
Commit: [`b03d6023c6921bc19902c5ac8ea2733228b75630`](https://github.com/NixOS/nixpkgs/commit/b03d6023c6921bc19902c5ac8ea2733228b75630) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b03d6023c6921bc19902c5ac8ea2733228b75630..pull/431634/head))
Merge: [`ab90051847f20de56323b75bb2066d1033fe0f7a`](https://github.com/NixOS/nixpkgs/commit/ab90051847f20de56323b75bb2066d1033fe0f7a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16805869467

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431634-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/88pbhlhfk0pfm0f3sp4slwb9k40qvjzc-uiua-0.17.0-dev.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431634-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mp94wjnp1yz29jwlzhhzcmj35p9nqa8p-uiua-0.17.0-dev.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431634-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dbh3ybsh1m0p3wgrlarb25lrbgiljy2z-uiua-0.17.0-dev.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uiua-unstable
