From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.3.0 -> 1.3.1
Date: Thu, 22 Jan 2026 04:31:28 +0000
Message-ID: <475590.c3782452429@nixpkgs.nixlore.dev>
In-Reply-To: <475590@nixpkgs.nixlore.dev>
References: <475590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475590#issuecomment-3782452429
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475590`
Commit: [`f0cdc1d033fff25dd1eabc9ff3990564ba1d7414`](https://github.com/NixOS/nixpkgs/commit/f0cdc1d033fff25dd1eabc9ff3990564ba1d7414) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0cdc1d033fff25dd1eabc9ff3990564ba1d7414..pull/475590/head))
Merge: [`ab4cdfcfb4dc78c010368350c295f3fa3dfea372`](https://github.com/NixOS/nixpkgs/commit/ab4cdfcfb4dc78c010368350c295f3fa3dfea372)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21236076406

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475590-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rh0xbsyrjrnk2afrp4zisan46zidxbzh-ly-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475590-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rm5c98axz987cf8javsdi9qsqgmpyabi-ly-1.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ly

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ly
