From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halo: 2.27.1 -> 2.27.2
Date: Sat, 07 Nov 2026 06:53:42 +0000
Message-ID: <584245.c6703600009@nixpkgs.nixlore.dev>
In-Reply-To: <584245@nixpkgs.nixlore.dev>
References: <584245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584245#issuecomment-6703600009
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584245`
Commit: [`884ae6745602ff130448909783011f2fcd13bcb3`](https://github.com/NixOS/nixpkgs/commit/884ae6745602ff130448909783011f2fcd13bcb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/884ae6745602ff130448909783011f2fcd13bcb3..pull/584245/head))
Merge: [`eadf284005728fbd0a5b31f40463c3cdddf2ce63`](https://github.com/NixOS/nixpkgs/commit/eadf284005728fbd0a5b31f40463c3cdddf2ce63)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348793759/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2xydlrbqpgfb5kg4ca6q85c8mk2sjrds-halo-2.27.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f40dvvvz52jbsbbsxjwi640dhbpycn76-halo-2.27.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- halo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- halo
