From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simit: init at 0.8.0
Date: Thu, 08 Oct 2026 23:45:21 +0000
Message-ID: <522962.c6071266088@nixpkgs.nixlore.dev>
In-Reply-To: <522962@nixpkgs.nixlore.dev>
References: <522962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522962#issuecomment-6071266088
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522962 --eval github --additional-package simit`
Commit: [`82595ae42248cb5ca46cecb5fbe4bb01228cf2ff`](https://github.com/NixOS/nixpkgs/commit/82595ae42248cb5ca46cecb5fbe4bb01228cf2ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82595ae42248cb5ca46cecb5fbe4bb01228cf2ff..pull/522962/head))
Merge: [`be08f67bdb0f04dc397e3a79e323f7a81eef913a`](https://github.com/NixOS/nixpkgs/commit/be08f67bdb0f04dc397e3a79e323f7a81eef913a)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37859967041

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522962-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/irwjy9ahfjykhi6m0bwkwmgwcz0z3f0q-simit-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522962-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/f71d94z1v9cm7gdsj67zqwcksvkbyn9i-simit-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522962-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/rg8xp6db9zc7dx3qkscg42ng27rhvk6a-simit-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- simit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- simit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- simit
