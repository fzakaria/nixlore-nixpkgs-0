From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reprepro: 5.4.7 -> 5.4.8
Date: Sat, 16 May 2026 14:16:14 +0000
Message-ID: <520894.c4467101024@nixpkgs.nixlore.dev>
In-Reply-To: <520894@nixpkgs.nixlore.dev>
References: <520894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520894#issuecomment-4467101024
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520894`
Commit: [`bf58d07bd98610d49e2d4271295847e36ade31b0`](https://github.com/NixOS/nixpkgs/commit/bf58d07bd98610d49e2d4271295847e36ade31b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf58d07bd98610d49e2d4271295847e36ade31b0..pull/520894/head))
Merge: [`8c65f446da92403eca206c8158e2cb8a8b41ce29`](https://github.com/NixOS/nixpkgs/commit/8c65f446da92403eca206c8158e2cb8a8b41ce29)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25964007553

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520894-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0s5fi5nn52095smm3l6af3g4n7x3ckbr-reprepro-5.4.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520894-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/lf53ryajy48djzwdlkdig91dhq9z86pb-reprepro-5.4.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520894-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/w3c5i46c8fahwpgr4clm1cs0rpzrvfyd-reprepro-5.4.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520894-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g0ix1fdmiz1vakbj3lif535hzcb5pf6l-reprepro-5.4.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reprepro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reprepro

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- reprepro

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- reprepro
