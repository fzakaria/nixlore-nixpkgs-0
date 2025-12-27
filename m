From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.11.28.post1 -> 2025.12.26
Date: Sat, 27 Dec 2025 12:09:46 +0000
Message-ID: <474544.c3693937665@nixpkgs.nixlore.dev>
In-Reply-To: <474544@nixpkgs.nixlore.dev>
References: <474544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474544#issuecomment-3693937665
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474544`
Commit: [`c149379dd1a5a31cbbc7c09c80c3ef29403fe658`](https://github.com/NixOS/nixpkgs/commit/c149379dd1a5a31cbbc7c09c80c3ef29403fe658) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c149379dd1a5a31cbbc7c09c80c3ef29403fe658..pull/474544/head))
Merge: [`0c56307d0626db9c5be5b82c54e61bf4cf7adb71`](https://github.com/NixOS/nixpkgs/commit/0c56307d0626db9c5be5b82c54e61bf4cf7adb71)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20538715717

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474544-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l28wbci3zrcp2h1hds35b6yrfi7p9m8x-ytdl-sub-2025.12.26 \
  /nix/store/g9wy084qklrrlrzbfcc4lkgxm5zd4njm-ytdl-sub-2025.12.26-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474544-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8kadil43x6ffxa7nlcc9pv8mcnqrdwm7-ytdl-sub-2025.12.26 \
  /nix/store/5j0wh8d3in140d3z73lqd1wlhc0js3xz-ytdl-sub-2025.12.26-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474544-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k3w24di5jf3n90y6zwhxiv5qishwqpc0-ytdl-sub-2025.12.26 \
  /nix/store/wb125165jljm21dnyyblzzf6gbgs523q-ytdl-sub-2025.12.26-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist
