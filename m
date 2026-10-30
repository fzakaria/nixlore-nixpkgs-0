From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: 0.25.0 -> 0.26.0
Date: Fri, 30 Oct 2026 06:20:31 +0000
Message-ID: <579602.c6516396514@nixpkgs.nixlore.dev>
In-Reply-To: <579602@nixpkgs.nixlore.dev>
References: <579602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579602#issuecomment-6516396514
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579602`
Commit: [`e812bd3029e609be263b5794764803b9066249cd`](https://github.com/NixOS/nixpkgs/commit/e812bd3029e609be263b5794764803b9066249cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e812bd3029e609be263b5794764803b9066249cd..pull/579602/head))
Merge: [`42c2cad0b0b82f780dc8d84578cefde5d1a00b0c`](https://github.com/NixOS/nixpkgs/commit/42c2cad0b0b82f780dc8d84578cefde5d1a00b0c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41011813302/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ivbpv67iiy5b2gvjhvfc1ybf75gjw4ds-raffi-0.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/znhz5xrmv3gq1wjkbmsk2lmzc7nbsidc-raffi-0.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- raffi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- raffi
