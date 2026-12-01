From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paru: 2.2.0 -> 2.2.1
Date: Tue, 01 Dec 2026 23:04:54 +0000
Message-ID: <595161.c7328773560@nixpkgs.nixlore.dev>
In-Reply-To: <595161@nixpkgs.nixlore.dev>
References: <595161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595161#issuecomment-7328773560
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595161`
Commit: [`e739cb38f581da2dbb9536da25578721f3d49d2c`](https://github.com/NixOS/nixpkgs/commit/e739cb38f581da2dbb9536da25578721f3d49d2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e739cb38f581da2dbb9536da25578721f3d49d2c..pull/595161/head))
Merge: [`a7ac756bb18b1a0dc4b72456e552daba0cccabcb`](https://github.com/NixOS/nixpkgs/commit/a7ac756bb18b1a0dc4b72456e552daba0cccabcb)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/46765135932/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/nqigwyyfchnfg7pj3pj4xwx6klwxqpi3-paru-2.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/fv4mmcpybsbc61l3bj63drzb72dgzs90-paru-2.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- paru

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- paru
