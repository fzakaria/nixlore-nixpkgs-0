From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: 0-unstable-2026-08-16 -> 0-unstable-2026-11-21
Date: Mon, 02 Nov 2026 10:08:06 +0000
Message-ID: <557344.c6574448244@nixpkgs.nixlore.dev>
In-Reply-To: <557344@nixpkgs.nixlore.dev>
References: <557344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557344#issuecomment-6574448244
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 557344`
Commit: [`624d84d4da2007a56d045d82eedb8c0a8a1d0d8e`](https://github.com/NixOS/nixpkgs/commit/624d84d4da2007a56d045d82eedb8c0a8a1d0d8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/624d84d4da2007a56d045d82eedb8c0a8a1d0d8e..pull/557344/head))
Merge: [`72c3e237487800a93d47912af57637f1418cdb01`](https://github.com/NixOS/nixpkgs/commit/72c3e237487800a93d47912af57637f1418cdb01)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41424438085/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/crrg0mqhrh2hd59wx8l8nkx1v0mcx3yj-airwindows-0-unstable-2026-10-31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1772p8rrf0fx4cg8icphmlmjama82x27-airwindows-0-unstable-2026-10-31
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- airwindows

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- airwindows
