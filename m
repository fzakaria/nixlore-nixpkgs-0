From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rad-key: init at 0.1.1
Date: Mon, 18 May 2026 23:05:18 +0000
Message-ID: <521748.c4483008365@nixpkgs.nixlore.dev>
In-Reply-To: <521748@nixpkgs.nixlore.dev>
References: <521748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521748#issuecomment-4483008365
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521748`
Commit: [`874aea6fcfd9fdbf196cdb4a548e6b914e1ee3f7`](https://github.com/NixOS/nixpkgs/commit/874aea6fcfd9fdbf196cdb4a548e6b914e1ee3f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/874aea6fcfd9fdbf196cdb4a548e6b914e1ee3f7..pull/521748/head))
Merge: [`822c769fb3355f4114398d10bcda50567aed5482`](https://github.com/NixOS/nixpkgs/commit/822c769fb3355f4114398d10bcda50567aed5482)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26065194222

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521748-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b7dl6vxd7pn4idrkxv9afxa8l1w1b7kk-rad-key-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521748-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/641l9m32qajyx5zsl1yv6bk7sig5rsbz-rad-key-0.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521748-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n5jqq7nlf1ri0n56w372z1h7ya9jqn7l-rad-key-0.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521748-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7khqnkjzsfjq0z19k7arj33yfg43capa-rad-key-0.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rad-key

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rad-key

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rad-key

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rad-key
