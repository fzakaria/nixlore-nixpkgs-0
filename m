From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscadPackages.bosl2: 2.0.779 -> 2.0.787
Date: Wed, 11 Nov 2026 12:25:37 +0000
Message-ID: <585966.c6795755395@nixpkgs.nixlore.dev>
In-Reply-To: <585966@nixpkgs.nixlore.dev>
References: <585966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585966#issuecomment-6795755395
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585966`
Commit: [`d01bd82b42ff1396ad7361bba61a21e8c0056ab9`](https://github.com/NixOS/nixpkgs/commit/d01bd82b42ff1396ad7361bba61a21e8c0056ab9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d01bd82b42ff1396ad7361bba61a21e8c0056ab9..pull/585966/head))
Merge: [`00f72146c84f4f05844d840061e06c6bdb3eba21`](https://github.com/NixOS/nixpkgs/commit/00f72146c84f4f05844d840061e06c6bdb3eba21)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43019766512/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2n4yd087vhsigp8clj2jkzgar8bzy0rc-openscad-package-bosl2-2.0.785
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f05bqpcs0g7axlg0ifnkrhidflcr8ibx-openscad-package-bosl2-2.0.785
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/61g9iw4s69n7543ym4d8sb6j2sxzrj1c-openscad-package-bosl2-2.0.785
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openscadPackages.bosl2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openscadPackages.bosl2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- openscadPackages.bosl2
