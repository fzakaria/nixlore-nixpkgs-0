From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ta-lib: 0.7.1 -> 0.8.4
Date: Mon, 26 Oct 2026 21:33:29 +0000
Message-ID: <562758.c6427865112@nixpkgs.nixlore.dev>
In-Reply-To: <562758@nixpkgs.nixlore.dev>
References: <562758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562758#issuecomment-6427865112
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026213329.7tDy9veHMU8SAmJrn17EZOWobMS3YJz5-FaRgjZk0NM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562758`
Commit: [`4a825f254cf87d224b602aa56115fc143648123a`](https://github.com/NixOS/nixpkgs/commit/4a825f254cf87d224b602aa56115fc143648123a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a825f254cf87d224b602aa56115fc143648123a..pull/562758/head))
Merge: [`df500ddaddc12e7c7ff22aa31ba3bb38ef8582ee`](https://github.com/NixOS/nixpkgs/commit/df500ddaddc12e7c7ff22aa31ba3bb38ef8582ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40404381757/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/liviybssr8z44rli6437ibaj86pf5nma-ta-lib-0.8.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5w8zipyyr1h3kzrf9pr8wxlspbaxixly-ta-lib-0.8.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ta-lib

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ta-lib
