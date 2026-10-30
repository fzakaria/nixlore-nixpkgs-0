From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.14.0 -> 2.15.1
Date: Fri, 30 Oct 2026 10:59:35 +0000
Message-ID: <561222.c6521043971@nixpkgs.nixlore.dev>
In-Reply-To: <561222@nixpkgs.nixlore.dev>
References: <561222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561222#issuecomment-6521043971
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 561222`
Commit: [`362c3b6b9fc7371084c492807a1e4f06bf123265`](https://github.com/NixOS/nixpkgs/commit/362c3b6b9fc7371084c492807a1e4f06bf123265) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/362c3b6b9fc7371084c492807a1e4f06bf123265..pull/561222/head))
Merge: [`5965d82c2b4743ebacee859c73212b2b1cca960b`](https://github.com/NixOS/nixpkgs/commit/5965d82c2b4743ebacee859c73212b2b1cca960b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41042641195/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hdiazcpk2jnzlcn4cl2533afigi9k2fs-fishnet-2.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dfss0qsppy3daan3095dqh03i5yl0r9a-fishnet-2.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fishnet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fishnet
