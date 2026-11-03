From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.14.0 -> 2.15.1
Date: Tue, 03 Nov 2026 07:37:48 +0000
Message-ID: <561222.c6598079480@nixpkgs.nixlore.dev>
In-Reply-To: <561222@nixpkgs.nixlore.dev>
References: <561222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561222#issuecomment-6598079480
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 561222`
Commit: [`5248d323f0870e633df0e23754b976bfacde8d5a`](https://github.com/NixOS/nixpkgs/commit/5248d323f0870e633df0e23754b976bfacde8d5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5248d323f0870e633df0e23754b976bfacde8d5a..pull/561222/head))
Merge: [`0b45cb827cf7d38c9d4c481b4dd916c80b89b4bc`](https://github.com/NixOS/nixpkgs/commit/0b45cb827cf7d38c9d4c481b4dd916c80b89b4bc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41595171930/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hv3i3x799zq4yal43b84m34qgkv64pyd-fishnet-2.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifgzx681h37iqdc290f36cmmqlpd26gd-fishnet-2.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fishnet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fishnet
