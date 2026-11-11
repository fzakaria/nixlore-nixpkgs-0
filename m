From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsnow: 3.9.9 -> 3.9.10
Date: Wed, 11 Nov 2026 11:41:09 +0000
Message-ID: <584678.c6794846341@nixpkgs.nixlore.dev>
In-Reply-To: <584678@nixpkgs.nixlore.dev>
References: <584678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584678#issuecomment-6794846341
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584678`
Commit: [`623ace056e40a6f75cacdb6d46c62c1fb3bffa2b`](https://github.com/NixOS/nixpkgs/commit/623ace056e40a6f75cacdb6d46c62c1fb3bffa2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/623ace056e40a6f75cacdb6d46c62c1fb3bffa2b..pull/584678/head))
Merge: [`eb87cbcb087b864a0d6eb9f90d0eaaa692f1e820`](https://github.com/NixOS/nixpkgs/commit/eb87cbcb087b864a0d6eb9f90d0eaaa692f1e820)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43013677076/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3d5bgi65rhfn6wbd80rar7alwfnf9h4c-xsnow-3.9.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xsnow
