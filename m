From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] part-db: 2.13.1 -> 2.20.4
Date: Tue, 03 Nov 2026 06:45:05 +0000
Message-ID: <580141.c6597279789@nixpkgs.nixlore.dev>
In-Reply-To: <580141@nixpkgs.nixlore.dev>
References: <580141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580141#issuecomment-6597279789
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580141`
Commit: [`bdfc6461886e2d0caa56fd8d78c931df4188c6ec`](https://github.com/NixOS/nixpkgs/commit/bdfc6461886e2d0caa56fd8d78c931df4188c6ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdfc6461886e2d0caa56fd8d78c931df4188c6ec..pull/580141/head))
Merge: [`1d413da05c0e32d6474118ddfcbda11a14f5387c`](https://github.com/NixOS/nixpkgs/commit/1d413da05c0e32d6474118ddfcbda11a14f5387c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41591394769/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cn1zmjyx0yhv7dmni57gyvhsaqa2glhv-part-db-2.20.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s44nmgh0ycqqwimw3zzcp302lmwmihrv-part-db-2.20.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- part-db

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- part-db
