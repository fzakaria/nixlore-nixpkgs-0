From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firezone-gateway: 1.6.3 -> 1.6.4
Date: Tue, 03 Nov 2026 04:19:50 +0000
Message-ID: <582384.c6595353858@nixpkgs.nixlore.dev>
In-Reply-To: <582384@nixpkgs.nixlore.dev>
References: <582384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582384#issuecomment-6595353858
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582384`
Commit: [`41bc88492f29fcdae6e8298e1c3a2736fbf84411`](https://github.com/NixOS/nixpkgs/commit/41bc88492f29fcdae6e8298e1c3a2736fbf84411) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41bc88492f29fcdae6e8298e1c3a2736fbf84411..pull/582384/head))
Merge: [`1b9a9a0ea3f978243f1e7fbb872ee011a4eee3b0`](https://github.com/NixOS/nixpkgs/commit/1b9a9a0ea3f978243f1e7fbb872ee011a4eee3b0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41576396370/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y950g47gf6s2jimn969h23w7n0bwnm29-firezone-gateway-1.6.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yavfj9za7wjj6v4fcmpbc6a1syl0jx01-firezone-gateway-1.6.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- firezone-gateway

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- firezone-gateway
