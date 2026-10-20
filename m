From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdogs-sdl: 2.4.0 -> 2.5.0
Date: Tue, 20 Oct 2026 04:56:45 +0000
Message-ID: <574879.c6283722035@nixpkgs.nixlore.dev>
In-Reply-To: <574879@nixpkgs.nixlore.dev>
References: <574879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574879#issuecomment-6283722035
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574879`
Commit: [`f31c48ffc899a990a6aed377531f45bb1cd45b57`](https://github.com/NixOS/nixpkgs/commit/f31c48ffc899a990a6aed377531f45bb1cd45b57) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f31c48ffc899a990a6aed377531f45bb1cd45b57..pull/574879/head))
Merge: [`f550d98ebdb2bdbccc4f8dc58e02ff0309f1d2b5`](https://github.com/NixOS/nixpkgs/commit/f550d98ebdb2bdbccc4f8dc58e02ff0309f1d2b5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39371081123/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/80fvp8sf6a16nh6bv33f6i2qi5yamg8p-cdogs-sdl-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yk4zv7yl00svn9x2yf6fmz7169d5iyvq-cdogs-sdl-2.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cdogs-sdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cdogs-sdl

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
