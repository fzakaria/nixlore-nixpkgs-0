From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-snowflake-exporter: 0-unstable-2026-10-07 -> 0-unstable-2026-11-03
Date: Sat, 07 Nov 2026 08:22:04 +0000
Message-ID: <584164.c6704435375@nixpkgs.nixlore.dev>
In-Reply-To: <584164@nixpkgs.nixlore.dev>
References: <584164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584164#issuecomment-6704435375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584164`
Commit: [`3f540bb89b17d01ed1dc12c5e1b5a1603de0e16f`](https://github.com/NixOS/nixpkgs/commit/3f540bb89b17d01ed1dc12c5e1b5a1603de0e16f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f540bb89b17d01ed1dc12c5e1b5a1603de0e16f..pull/584164/head))
Merge: [`068d4116ad5d876abab272173d5d8dff4e6e392a`](https://github.com/NixOS/nixpkgs/commit/068d4116ad5d876abab272173d5d8dff4e6e392a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42354788365/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/83n0lvzfkgmifkcq9zx5kfy9ryzigc1a-prometheus-snowflake-exporter-0-unstable-2026-11-03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dl4qbkljiknb1zczr9yh793gy0711iwj-prometheus-snowflake-exporter-0-unstable-2026-11-03
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f3ds67rgkxyw0nfkvxj0zw18xd6y6z14-prometheus-snowflake-exporter-0-unstable-2026-11-03
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-snowflake-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-snowflake-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-snowflake-exporter
