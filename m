From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] questdb: 9.4.3 -> 10.2.0
Date: Fri, 30 Oct 2026 11:42:17 +0000
Message-ID: <549989.c6521791498@nixpkgs.nixlore.dev>
In-Reply-To: <549989@nixpkgs.nixlore.dev>
References: <549989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549989#issuecomment-6521791498
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 549989`
Commit: [`6a5b73f317e03e7bed916454a8aa985baa6d93c7`](https://github.com/NixOS/nixpkgs/commit/6a5b73f317e03e7bed916454a8aa985baa6d93c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a5b73f317e03e7bed916454a8aa985baa6d93c7..pull/549989/head))
Merge: [`225374e1cfc7c1ecaaf3a8dedfaece21129380c1`](https://github.com/NixOS/nixpkgs/commit/225374e1cfc7c1ecaaf3a8dedfaece21129380c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41049690948/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2vdg386iyqpmipqh9ydzkhl8q5k66j9x-questdb-10.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2x5kbff3l8sy6ns9l28815bdi1p7h5hq-questdb-10.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- questdb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- questdb
