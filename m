From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ngff-zarr: 0.36.0 -> 0.37.0
Date: Wed, 01 Jul 2026 22:52:54 +0000
Message-ID: <537605.c4860664968@nixpkgs.nixlore.dev>
In-Reply-To: <537605@nixpkgs.nixlore.dev>
References: <537605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537605#issuecomment-4860664968
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537605`
Commit: [`6c2d6b218e481a8470ffb44439f3c848a7644e16`](https://github.com/NixOS/nixpkgs/commit/6c2d6b218e481a8470ffb44439f3c848a7644e16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c2d6b218e481a8470ffb44439f3c848a7644e16..pull/537605/head))
Merge: [`99b68d8e26bb435e46b0a87e5a2874c0cab5288b`](https://github.com/NixOS/nixpkgs/commit/99b68d8e26bb435e46b0a87e5a2874c0cab5288b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28552512866/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/n7dn5gvvryc6n4ylsm89xlyq7z65c9wm-python3.13-multiscale-spatial-image-2.1.0-dist \
  /nix/store/c9s6xhxda31m36468djr4x2cpnya62w8-python3.13-ngff-zarr-0.37.0-dist \
  /nix/store/5xpbcc6pkn6rmkdwmvj4n1xllvv1bjl1-python3.14-multiscale-spatial-image-2.1.0 \
  /nix/store/6f64ay0kz6x5j75f0y0dc8hzay9x1a0p-python3.14-ngff-zarr-0.37.0-dist \
  /nix/store/vwgxhszq60hydla75ddlvfilikvjhhni-python3.13-multiscale-spatial-image-2.1.0 \
  /nix/store/7rnw4kfpgjw381w5ikimcgr0v5dl28zm-python3.14-multiscale-spatial-image-2.1.0-dist \
  /nix/store/6kxs5bjxcjyyhkwkkqjhj79c74ylr96j-python3.14-ngff-zarr-0.37.0 \
  /nix/store/k0pxgwz6axlj8ab0grh4ihk0wi8w9zaa-python3.13-ngff-zarr-0.37.0
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- python313Packages.multiscale-spatial-image
- python313Packages.ngff-zarr
- python314Packages.multiscale-spatial-image
- python314Packages.ngff-zarr

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
