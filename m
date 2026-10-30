From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serviio: 2.4 -> 2.5
Date: Fri, 30 Oct 2026 17:02:29 +0000
Message-ID: <522878.c6528551348@nixpkgs.nixlore.dev>
In-Reply-To: <522878@nixpkgs.nixlore.dev>
References: <522878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522878#issuecomment-6528551348
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 522878 --eval local`
Commit: [`1639a5fa5781fd917cd4037a296ac9f64ec1e0a5`](https://github.com/NixOS/nixpkgs/commit/1639a5fa5781fd917cd4037a296ac9f64ec1e0a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1639a5fa5781fd917cd4037a296ac9f64ec1e0a5..pull/522878/head))
Merge: [`14167e473ac09247862fd180b0ecb94fe73e8067`](https://github.com/NixOS/nixpkgs/commit/14167e473ac09247862fd180b0ecb94fe73e8067)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41094062530/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0j9vc149rwjs8g2nkaqpv3ii0f7sxybk-serviio-2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8zg4cxqxk2nnlkg725hc844a46mz7b9-serviio-2.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- serviio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- serviio
