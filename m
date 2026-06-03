From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gex: 0.6.4 -> 0.6.7
Date: Wed, 03 Jun 2026 17:55:32 +0000
Message-ID: <527666.c4615269143@nixpkgs.nixlore.dev>
In-Reply-To: <527666@nixpkgs.nixlore.dev>
References: <527666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527666#issuecomment-4615269143
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527666`
Commit: [`794f752063e28d8fd9785714857fb44825ce2500`](https://github.com/NixOS/nixpkgs/commit/794f752063e28d8fd9785714857fb44825ce2500) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/794f752063e28d8fd9785714857fb44825ce2500..pull/527666/head))
Merge: [`c6d1332718760a4cde2fbb4000b0527a61610c1f`](https://github.com/NixOS/nixpkgs/commit/c6d1332718760a4cde2fbb4000b0527a61610c1f)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26902554474

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527666-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mffm94z5fhsk707dr6cqmzhjxvjw1r0q-gex-0.6.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527666-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zab95sf2xjgc7iifhwvhjwdif9qdvdr6-gex-0.6.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527666-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/9pygnbj6z17j5z2isw7vz0cf5rqx1s2w-gex-0.6.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527666-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/aarc1vg8mfzgmf2fkla8b5by732vfgs9-gex-0.6.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gex

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gex

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gex

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gex
