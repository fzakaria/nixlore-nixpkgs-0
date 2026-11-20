From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halo: 2.27.2 -> 2.27.3
Date: Fri, 20 Nov 2026 21:07:01 +0000
Message-ID: <590220.c7050632666@nixpkgs.nixlore.dev>
In-Reply-To: <590220@nixpkgs.nixlore.dev>
References: <590220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590220#issuecomment-7050632666
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590220`
Commit: [`585b577c703e00b6a9f05fc450b9e21a9d3e402a`](https://github.com/NixOS/nixpkgs/commit/585b577c703e00b6a9f05fc450b9e21a9d3e402a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/585b577c703e00b6a9f05fc450b9e21a9d3e402a..pull/590220/head))
Merge: [`1050003d68de3c32234d1de843dfc30e54e6d884`](https://github.com/NixOS/nixpkgs/commit/1050003d68de3c32234d1de843dfc30e54e6d884)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44817069513/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hf999xql4h3fxj251f2s4bsfbr87c345-halo-2.27.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0rpcbwycbiy9hzjl8x3ywnk7f4yyc2sq-halo-2.27.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- halo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- halo
