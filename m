From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freefilesync: 14.12 -> 14.13
Date: Sun, 18 Oct 2026 09:23:23 +0000
Message-ID: <575379.c6248199277@nixpkgs.nixlore.dev>
In-Reply-To: <575379@nixpkgs.nixlore.dev>
References: <575379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575379#issuecomment-6248199277
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575379`
Commit: [`08e5887a1212182e035beade20e2b9999d63fc96`](https://github.com/NixOS/nixpkgs/commit/08e5887a1212182e035beade20e2b9999d63fc96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08e5887a1212182e035beade20e2b9999d63fc96..pull/575379/head))
Merge: [`3fb9c6bce0764201c1bd29291536003298903ebd`](https://github.com/NixOS/nixpkgs/commit/3fb9c6bce0764201c1bd29291536003298903ebd)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/39114189199/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/giw0pq59aw87wd15xvj9xjmk349hl8na-freefilesync-14.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/l949h95xy32m4frygf42w0kkj10az79z-freefilesync-14.13
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- freefilesync

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- freefilesync
