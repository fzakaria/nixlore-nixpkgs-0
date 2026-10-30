From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.fbneo: 0-unstable-2026-09-23 -> 0-unstable-2026-10-26
Date: Fri, 30 Oct 2026 10:02:23 +0000
Message-ID: <570403.c6520058751@nixpkgs.nixlore.dev>
In-Reply-To: <570403@nixpkgs.nixlore.dev>
References: <570403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570403#issuecomment-6520058751
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570403`
Commit: [`d89a860b7415c24b8c4e67b39a05fe29cc6f181b`](https://github.com/NixOS/nixpkgs/commit/d89a860b7415c24b8c4e67b39a05fe29cc6f181b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d89a860b7415c24b8c4e67b39a05fe29cc6f181b..pull/570403/head))
Merge: [`a92aa2feeaf473b0e9ae36ba8df54bdb7c3b7c4c`](https://github.com/NixOS/nixpkgs/commit/a92aa2feeaf473b0e9ae36ba8df54bdb7c3b7c4c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41029299730/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/brc9jw8qlh3k19pqk08v500lg4q7qhfw-libretro-fbneo-0-unstable-2026-10-26 \
  /nix/store/4cgw7m1a7q0by9nw308pk18pasd4jyln-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g9pb5cbmyhwgfw9m47jd2dcc6d167dhf-libretro-fbneo-0-unstable-2026-10-26 \
  /nix/store/9gjgsb7xkr8136z94043lqzyi6z5al8h-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libretro.fbneo
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libretro.fbneo
- retroarch-full
