From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.17.0-dev.1 -> 0.17.0-dev.2
Date: Thu, 07 Aug 2025 01:08:38 +0000
Message-ID: <431634.c3162073404@nixpkgs.nixlore.dev>
In-Reply-To: <431634@nixpkgs.nixlore.dev>
References: <431634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431634#issuecomment-3162073404
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431634`
Commit: [`c1782eb6476cba72403313b24bebeca8574a5b3f`](https://github.com/NixOS/nixpkgs/commit/c1782eb6476cba72403313b24bebeca8574a5b3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1782eb6476cba72403313b24bebeca8574a5b3f..pull/431634/head))
Merge: [`459fab728337ece6edc727cb84b35a1d04c30823`](https://github.com/NixOS/nixpkgs/commit/459fab728337ece6edc727cb84b35a1d04c30823)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16792129808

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
