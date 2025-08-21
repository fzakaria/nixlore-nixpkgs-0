From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.9 -> 2.9.1
Date: Thu, 21 Aug 2025 20:45:34 +0000
Message-ID: <435646.c3212021937@nixpkgs.nixlore.dev>
In-Reply-To: <435646@nixpkgs.nixlore.dev>
References: <435646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435646#issuecomment-3212021937
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435646`
Commit: [`6cec4af21a4117c46776476b2ae74b49f01c5dbd`](https://github.com/NixOS/nixpkgs/commit/6cec4af21a4117c46776476b2ae74b49f01c5dbd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6cec4af21a4117c46776476b2ae74b49f01c5dbd..pull/435646/head))
Merge: [`42b69c8b8e6d6572b447415030f0be6c33f1a27d`](https://github.com/NixOS/nixpkgs/commit/42b69c8b8e6d6572b447415030f0be6c33f1a27d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17138458508

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435646-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r2694ykkp76p3hwghmx48rbznlm0ssv3-ncdu-2.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435646-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0620630kxddxpp7fc5l3h49zj4qkrqfa-ncdu-2.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435646-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mafm5pmki1s8dndls28n0y1bzi9ns066-ncdu-2.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu
