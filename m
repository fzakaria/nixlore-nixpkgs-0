From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: 3.4.0 -> 3.5.0
Date: Fri, 30 Oct 2026 10:41:21 +0000
Message-ID: <562675.c6520730934@nixpkgs.nixlore.dev>
In-Reply-To: <562675@nixpkgs.nixlore.dev>
References: <562675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562675#issuecomment-6520730934
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 562675`
Commit: [`1bab9c55428b755f20ed6344413d2bcb4d709b7e`](https://github.com/NixOS/nixpkgs/commit/1bab9c55428b755f20ed6344413d2bcb4d709b7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1bab9c55428b755f20ed6344413d2bcb4d709b7e..pull/562675/head))
Merge: [`dea85f5a6a68f1e3cc3cbe1664ce6b3be8a5e60e`](https://github.com/NixOS/nixpkgs/commit/dea85f5a6a68f1e3cc3cbe1664ce6b3be8a5e60e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41042284701/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wi0hiqwwlfxl6cw83ynwb32zrf23nvhs-tradingview-3.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tradingview

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
