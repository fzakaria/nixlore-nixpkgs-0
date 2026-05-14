From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scip: 0.6.1 -> 0.7.1
Date: Thu, 14 May 2026 17:23:13 +0000
Message-ID: <520149.c4453040846@nixpkgs.nixlore.dev>
In-Reply-To: <520149@nixpkgs.nixlore.dev>
References: <520149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520149#issuecomment-4453040846
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520149`
Commit: [`8f1bccfb21efbc74d2b1d0486b4a69d27df7a43d`](https://github.com/NixOS/nixpkgs/commit/8f1bccfb21efbc74d2b1d0486b4a69d27df7a43d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f1bccfb21efbc74d2b1d0486b4a69d27df7a43d..pull/520149/head))
Merge: [`832699aebcd08d9e2fd6a9e464a66cd2ce28e167`](https://github.com/NixOS/nixpkgs/commit/832699aebcd08d9e2fd6a9e464a66cd2ce28e167)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25874299683

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520149-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/z4dmwgw7qbdy63m6g3wn2cr31xwsqsg4-scip-0.7.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520149-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/cvqd9k0q8fmphmwaaw446cq9995fnaa6-scip-0.7.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520149-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qmc49h19dm23zchl74wwcs5pcl7z8vih-scip-0.7.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520149-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2712f6ix38ffv5b4iwvy2k1jriidaajh-scip-0.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scip

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- scip

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- scip
