From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxclocker: 1.5.1 -> 1.5.1-unstable-2026-08-19
Date: Thu, 03 Sep 2026 12:36:39 +0000
Message-ID: <525599.c5525853506@nixpkgs.nixlore.dev>
In-Reply-To: <525599@nixpkgs.nixlore.dev>
References: <525599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525599#issuecomment-5525853506
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 525599 -p tuxclocker-without-unfree`
Commit: [`244cd4948ff1dc3e5dee5e8b2bd0068bb2688fcd`](https://github.com/NixOS/nixpkgs/commit/244cd4948ff1dc3e5dee5e8b2bd0068bb2688fcd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/244cd4948ff1dc3e5dee5e8b2bd0068bb2688fcd..pull/525599/head))
Merge: [`7475ebf6f7e0c30bbad9d28de2f1ae22eade788a`](https://github.com/NixOS/nixpkgs/commit/7475ebf6f7e0c30bbad9d28de2f1ae22eade788a)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33755882986/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/r0yl18c32w9xp7lzkfgawvbqdrck1l8h-tuxclocker-1.5.1-unstable-2026-08-19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/dfh56rk9znm01shyn5pqh1bqw3vzc01j-tuxclocker-1.5.1-unstable-2026-08-19
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- tuxclocker-without-unfree

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- tuxclocker-without-unfree
