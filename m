From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] core: init at 0-unstable-2026-10-16
Date: Tue, 20 Oct 2026 21:55:49 +0000
Message-ID: <431137.c6302563116@nixpkgs.nixlore.dev>
In-Reply-To: <431137@nixpkgs.nixlore.dev>
References: <431137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431137#issuecomment-6302563116
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 431137`
Commit: [`fd52c0dca0980e3360cd48890268a1e1d16efff5`](https://github.com/NixOS/nixpkgs/commit/fd52c0dca0980e3360cd48890268a1e1d16efff5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd52c0dca0980e3360cd48890268a1e1d16efff5..pull/431137/head))
Merge: [`a40428040c89b4dcaf51c764e02394a79746efa3`](https://github.com/NixOS/nixpkgs/commit/a40428040c89b4dcaf51c764e02394a79746efa3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39502781695/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i629c6bailvinw942s55xs67mhfnmcds-core-0.0.2-unstable-2026-10-14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- core

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
