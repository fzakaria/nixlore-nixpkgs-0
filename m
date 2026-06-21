From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] higan: 115-unstable-2024-09-04 -> 115-unstable-2025-08-30
Date: Sun, 21 Jun 2026 17:11:30 +0000
Message-ID: <533965.c4762699428@nixpkgs.nixlore.dev>
In-Reply-To: <533965@nixpkgs.nixlore.dev>
References: <533965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533965#issuecomment-4762699428
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533965`
Commit: [`c69a50cd71a62c57a1877342c7485b7ee91baba9`](https://github.com/NixOS/nixpkgs/commit/c69a50cd71a62c57a1877342c7485b7ee91baba9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c69a50cd71a62c57a1877342c7485b7ee91baba9..pull/533965/head))
Merge: [`dc67dfd3277373b69ce6de04cc771cb1b613c118`](https://github.com/NixOS/nixpkgs/commit/dc67dfd3277373b69ce6de04cc771cb1b613c118)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27911261658

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533965-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gzbprr0gbrzjwb5bjp64jsyyr0aw2d9q-higan-115-unstable-2025-08-30
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533965-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3k5g2x92m7933k5b0pbmb62kk8g21p0f-higan-115-unstable-2025-08-30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- higan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- higan

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
