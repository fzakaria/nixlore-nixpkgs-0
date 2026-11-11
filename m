From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc-menu-generator: 0.2.0-unstable-2026-10-29 -> 0.2.0-unstable-2026-11-06
Date: Wed, 11 Nov 2026 10:34:40 +0000
Message-ID: <586583.c6793520158@nixpkgs.nixlore.dev>
In-Reply-To: <586583@nixpkgs.nixlore.dev>
References: <586583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586583#issuecomment-6793520158
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586583`
Commit: [`962e4a2fc8320e49b8d3828e519c160c01a06a26`](https://github.com/NixOS/nixpkgs/commit/962e4a2fc8320e49b8d3828e519c160c01a06a26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/962e4a2fc8320e49b8d3828e519c160c01a06a26..pull/586583/head))
Merge: [`bf3d421e51c8917bc555965b9bf24f037fb9528e`](https://github.com/NixOS/nixpkgs/commit/bf3d421e51c8917bc555965b9bf24f037fb9528e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43003727895/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j1yc14g0hnh2xyvbffmpanggabmqpwrr-labwc-menu-generator-0.2.0-unstable-2026-11-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ln0c2srk9s5g4avz98s4wp8ypn7ix61l-labwc-menu-generator-0.2.0-unstable-2026-11-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8kw0xpfg4fvigm5n99abs10l9j8pahph-labwc-menu-generator-0.2.0-unstable-2026-11-06
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- labwc-menu-generator

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- labwc-menu-generator

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- labwc-menu-generator
