From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi-power-menu: 0.3.1 -> 0.3.2
Date: Sat, 20 Sep 2025 00:25:46 +0000
Message-ID: <444471.c3314286291@nixpkgs.nixlore.dev>
In-Reply-To: <444471@nixpkgs.nixlore.dev>
References: <444471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444471#issuecomment-3314286291
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444471`
Commit: [`a3b1f1c196168ac8ad334ba8d46bd282f50f8fea`](https://github.com/NixOS/nixpkgs/commit/a3b1f1c196168ac8ad334ba8d46bd282f50f8fea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3b1f1c196168ac8ad334ba8d46bd282f50f8fea..pull/444471/head))
Merge: [`6c7bbee45231fe8f7d4ae90784fabd3c4a9f9047`](https://github.com/NixOS/nixpkgs/commit/6c7bbee45231fe8f7d4ae90784fabd3c4a9f9047)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17872592743

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444471-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yhg4cd19a55ynrwhf33mganhs6n53kjp-wofi-power-menu-0.3.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444471-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8f9zswlflr5x0fypjsjp2vg322cinpig-wofi-power-menu-0.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wofi-power-menu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wofi-power-menu

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
