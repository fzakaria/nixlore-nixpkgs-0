From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] untrunc-anthwlock: 0-unstable-2026-08-20 -> 0-unstable-2026-11-01
Date: Fri, 06 Nov 2026 01:50:42 +0000
Message-ID: <582545.c6674684118@nixpkgs.nixlore.dev>
In-Reply-To: <582545@nixpkgs.nixlore.dev>
References: <582545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582545#issuecomment-6674684118
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582545`
Commit: [`ee9ac44ebd5fcbe89e53fc3a538ed26f9bdb433e`](https://github.com/NixOS/nixpkgs/commit/ee9ac44ebd5fcbe89e53fc3a538ed26f9bdb433e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee9ac44ebd5fcbe89e53fc3a538ed26f9bdb433e..pull/582545/head))
Merge: [`ca71a93ada7d80f1a40c9e315ba10e2aa1241b9d`](https://github.com/NixOS/nixpkgs/commit/ca71a93ada7d80f1a40c9e315ba10e2aa1241b9d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42146161745/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ncvgj741xdfzr5rmhj3j6iqiyycj9wp-untrunc-anthwlock-0-unstable-2026-11-01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xb24qwc00srzq3jzwrnz2qpg22qdiam1-untrunc-anthwlock-0-unstable-2026-11-01
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- untrunc-anthwlock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- untrunc-anthwlock
