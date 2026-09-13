From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freefilesync: 14.11 -> 14.12
Date: Sun, 13 Sep 2026 20:09:09 +0000
Message-ID: <562220.c5655799710@nixpkgs.nixlore.dev>
In-Reply-To: <562220@nixpkgs.nixlore.dev>
References: <562220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562220#issuecomment-5655799710
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 562220`
Commit: [`6ac1dc2211c320aac10a3aab182c01d729a692ec`](https://github.com/NixOS/nixpkgs/commit/6ac1dc2211c320aac10a3aab182c01d729a692ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ac1dc2211c320aac10a3aab182c01d729a692ec..pull/562220/head))
Merge: [`edb6fe95766bf564adc20adc035a4e99a4af64d9`](https://github.com/NixOS/nixpkgs/commit/edb6fe95766bf564adc20adc035a4e99a4af64d9)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/34779580828/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/f80p932g859j60ranj54mn4dkdzz1fv0-freefilesync-14.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/aaz5mfpf4rk98wwjkh2rvmxmwv7wsjar-freefilesync-14.12
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- freefilesync

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- freefilesync
