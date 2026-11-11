From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint-themes: 2.4.3 -> 2.4.4
Date: Wed, 11 Nov 2026 10:33:08 +0000
Message-ID: <586532.c6793490098@nixpkgs.nixlore.dev>
In-Reply-To: <586532@nixpkgs.nixlore.dev>
References: <586532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586532#issuecomment-6793490098
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586532`
Commit: [`c45a566bdb8a64194b3464770bf3edbb0148af36`](https://github.com/NixOS/nixpkgs/commit/c45a566bdb8a64194b3464770bf3edbb0148af36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c45a566bdb8a64194b3464770bf3edbb0148af36..pull/586532/head))
Merge: [`29d650c0308759b6a1e02fda92dadffa1b702a29`](https://github.com/NixOS/nixpkgs/commit/29d650c0308759b6a1e02fda92dadffa1b702a29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43004190966/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9wms8k60bz7nmy5qn08w9nn1w9zr1n2h-mint-themes-2.4.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xr144lhz7p6dyi3a1snpybqbr5jsj6yd-mint-themes-2.4.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mint-themes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mint-themes
