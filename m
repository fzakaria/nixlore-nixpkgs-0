From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydralauncher: 4.1.6 -> 4.2.0
Date: Fri, 30 Oct 2026 06:26:47 +0000
Message-ID: <578898.c6516480729@nixpkgs.nixlore.dev>
In-Reply-To: <578898@nixpkgs.nixlore.dev>
References: <578898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578898#issuecomment-6516480729
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578898`
Commit: [`ee49b7e0ecc9340781751ff048a8fbdba95abd45`](https://github.com/NixOS/nixpkgs/commit/ee49b7e0ecc9340781751ff048a8fbdba95abd45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee49b7e0ecc9340781751ff048a8fbdba95abd45..pull/578898/head))
Merge: [`bc201be7d6fee9a1f51017a4981b80a163f5d83e`](https://github.com/NixOS/nixpkgs/commit/bc201be7d6fee9a1f51017a4981b80a163f5d83e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41013875201/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2wm20v2yfd26cq023jvsqb3zb2xq9fyp-hydralauncher-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dafz815x9la7s4s654ycydnlp5z5x3mi-hydralauncher-4.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hydralauncher

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hydralauncher
