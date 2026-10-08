From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rauthy: 0.36.2 -> 0.37.1
Date: Thu, 08 Oct 2026 17:42:05 +0000
Message-ID: <562580.c6065656539@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580#issuecomment-6065656539
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 562580 --additional-package rauthy`
Commit: [`43f4b34b41505a65ee09cafc5c813ccc5c2cdf07`](https://github.com/NixOS/nixpkgs/commit/43f4b34b41505a65ee09cafc5c813ccc5c2cdf07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43f4b34b41505a65ee09cafc5c813ccc5c2cdf07..pull/562580/head))
Merge: [`9da96542cd4e3fc694c84efa1c6ce9571d769f05`](https://github.com/NixOS/nixpkgs/commit/9da96542cd4e3fc694c84efa1c6ce9571d769f05)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37810486054

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-562580-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/kjw7q3ggcqj6xyfp1zqgymaa0w2d44hc-rauthy-0.37.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-562580-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/ryg00pwmigf4s4a0ggypb7hcs2dlc843-rauthy-0.37.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-562580-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/awnzp078q6r7kqpcy54cn88jnazaxf0d-rauthy-0.37.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rauthy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rauthy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rauthy
