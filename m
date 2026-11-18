From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqtt_cpp: 13.2.3 -> 13.2.4
Date: Wed, 18 Nov 2026 21:16:42 +0000
Message-ID: <589748.c6991890825@nixpkgs.nixlore.dev>
In-Reply-To: <589748@nixpkgs.nixlore.dev>
References: <589748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589748#issuecomment-6991890825
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589748`
Commit: [`387e44f58ef5959c1760b4ffe0c33202c7292b39`](https://github.com/NixOS/nixpkgs/commit/387e44f58ef5959c1760b4ffe0c33202c7292b39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/387e44f58ef5959c1760b4ffe0c33202c7292b39..pull/589748/head))
Merge: [`fcae2671e98e6dd29de2d1fec3cededaa3930dc0`](https://github.com/NixOS/nixpkgs/commit/fcae2671e98e6dd29de2d1fec3cededaa3930dc0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44396295072/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/97zw73jzq62x163dwcf4b7yqbf1yj7xi-mqtt_cpp-13.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4y37pnsg6zc2bg6kl5dz4sh2br47xl7-mqtt_cpp-13.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n89p0n6mvm8ncncvp8dzbxn2l4430jxh-mqtt_cpp-13.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mqtt_cpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mqtt_cpp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mqtt_cpp
