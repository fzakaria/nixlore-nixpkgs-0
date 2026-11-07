From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: 3.4.0 -> 3.5.0
Date: Sat, 07 Nov 2026 07:24:06 +0000
Message-ID: <562675.c6703882593@nixpkgs.nixlore.dev>
In-Reply-To: <562675@nixpkgs.nixlore.dev>
References: <562675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562675#issuecomment-6703882593
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 562675`
Commit: [`fe7b11d08e21618be34f23776fa173af6eb8d2f1`](https://github.com/NixOS/nixpkgs/commit/fe7b11d08e21618be34f23776fa173af6eb8d2f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe7b11d08e21618be34f23776fa173af6eb8d2f1..pull/562675/head))
Merge: [`d7aa35844221dda4462287eb9a8c26d6754f572d`](https://github.com/NixOS/nixpkgs/commit/d7aa35844221dda4462287eb9a8c26d6754f572d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42350942125/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yz79wm6zw9c95dk7nl2vhvwd58z10z4i-tradingview-3.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tradingview

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
