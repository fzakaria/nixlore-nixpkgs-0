From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rucola: 0.5.0 -> 0.9.0
Date: Sun, 07 Jun 2026 18:32:46 +0000
Message-ID: <529216.c4643636312@nixpkgs.nixlore.dev>
In-Reply-To: <529216@nixpkgs.nixlore.dev>
References: <529216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529216#issuecomment-4643636312
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529216`
Commit: [`71620f702e1395b23f0cc5e5958d5776e3f58c8c`](https://github.com/NixOS/nixpkgs/commit/71620f702e1395b23f0cc5e5958d5776e3f58c8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71620f702e1395b23f0cc5e5958d5776e3f58c8c..pull/529216/head))
Merge: [`24c7c9b5e9f48997bb7d1da6aa1ac93027e3c3ad`](https://github.com/NixOS/nixpkgs/commit/24c7c9b5e9f48997bb7d1da6aa1ac93027e3c3ad)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27100794367

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529216-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kl774ssbjp1zs1kr5fddfax9iqxj1nar-rucola-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529216-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1j6kayfxwacwwzc8w1b93ix30922bav9-rucola-0.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529216-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dq1zymzv11ahjdsf9ph5m8w7c55724z8-rucola-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529216-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dbl4lba0b1gr9642k0ibsz3n9zzmbdxh-rucola-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rucola

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rucola

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rucola

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rucola
