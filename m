From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] wofi-power-menu: 0.3.1 -> 0.3.2
Date: Sat, 20 Sep 2025 00:42:26 +0000
Message-ID: <444475.c3314306560@nixpkgs.nixlore.dev>
In-Reply-To: <444475@nixpkgs.nixlore.dev>
References: <444475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444475#issuecomment-3314306560
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444475`
Commit: [`359fad89d552cf079a40e293d415e4df7b9ea4d9`](https://github.com/NixOS/nixpkgs/commit/359fad89d552cf079a40e293d415e4df7b9ea4d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/359fad89d552cf079a40e293d415e4df7b9ea4d9..pull/444475/head))
Merge: [`6c64b6f8a620e18197aee113425637f6e6637cd5`](https://github.com/NixOS/nixpkgs/commit/6c64b6f8a620e18197aee113425637f6e6637cd5)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17872821217

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444475-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/82vvh2s7j4vhyxgdz7bl2p5gaa3b0ajx-wofi-power-menu-0.3.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444475-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5k795r7rq48vw4m1fa9rj1l2dqzdn8hq-wofi-power-menu-0.3.2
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
