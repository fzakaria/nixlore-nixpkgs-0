From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstyle: 0.15.1 -> 0.15.2
Date: Thu, 22 Oct 2026 05:29:18 +0000
Message-ID: <573089.c6333500386@nixpkgs.nixlore.dev>
In-Reply-To: <573089@nixpkgs.nixlore.dev>
References: <573089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573089#issuecomment-6333500386
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573089`
Commit: [`f6080a784afe72bea63d0ffc11a8df37ec7e8b3b`](https://github.com/NixOS/nixpkgs/commit/f6080a784afe72bea63d0ffc11a8df37ec7e8b3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6080a784afe72bea63d0ffc11a8df37ec7e8b3b..pull/573089/head))
Merge: [`23b81705f0cd29528c7fb6a67255fd7956971754`](https://github.com/NixOS/nixpkgs/commit/23b81705f0cd29528c7fb6a67255fd7956971754)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39439488086/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6b3f3i5vy070ffnb7620aarx3gy7460i-typstyle-0.15.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2b7i99fw8fzdaz4dmd8ynz7in78mr9f2-typstyle-0.15.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8mxsrxzm03b2s45mz6wdafx1pcjrhql-typstyle-0.15.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- typstyle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- typstyle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- typstyle
