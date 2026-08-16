From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freefilesync: 14.10 -> 14.11
Date: Sun, 16 Aug 2026 19:52:36 +0000
Message-ID: <552638.c5309361546@nixpkgs.nixlore.dev>
In-Reply-To: <552638@nixpkgs.nixlore.dev>
References: <552638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552638#issuecomment-5309361546
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 552638`
Commit: [`cf56969c5c0587aaf37ab018ef24bc878ca6fe10`](https://github.com/NixOS/nixpkgs/commit/cf56969c5c0587aaf37ab018ef24bc878ca6fe10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf56969c5c0587aaf37ab018ef24bc878ca6fe10..pull/552638/head))
Merge: [`6f6ecd489ddf5b2294e6453072ddffdb74d3c5b1`](https://github.com/NixOS/nixpkgs/commit/6f6ecd489ddf5b2294e6453072ddffdb74d3c5b1)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/31968525435/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/4w6m6dcj6grpi3d1c11k3vgnbds96118-freefilesync-14.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/y0zm1ircdilkwi4xavh7c0jdl3my9jb1-freefilesync-14.11
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- freefilesync

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- freefilesync
