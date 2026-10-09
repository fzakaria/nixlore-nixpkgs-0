From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simit: init at 0.8.0
Date: Fri, 09 Oct 2026 02:51:18 +0000
Message-ID: <522962.c6073258998@nixpkgs.nixlore.dev>
In-Reply-To: <522962@nixpkgs.nixlore.dev>
References: <522962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522962#issuecomment-6073258998
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522962 --eval github --additional-package simit`
Commit: [`075a5132e4d1ba34821223eb2185e6da01456773`](https://github.com/NixOS/nixpkgs/commit/075a5132e4d1ba34821223eb2185e6da01456773) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/075a5132e4d1ba34821223eb2185e6da01456773..pull/522962/head))
Merge: [`20aa852517c84856f175f11e8e2bc7fcadba61e8`](https://github.com/NixOS/nixpkgs/commit/20aa852517c84856f175f11e8e2bc7fcadba61e8)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37875328377

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522962-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/fy58micykfpxi627xsjp3r7fa0scfqj9-simit-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522962-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/3dfz55yg0ax0r7r4myn88v5kav6aa9q5-simit-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522962-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/7ycna5i9x217jbcj4qzmg26dpd6lx3k8-simit-0.8.0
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
