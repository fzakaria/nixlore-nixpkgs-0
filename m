From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plus42: 1.4 -> 1.5.1
Date: Tue, 03 Nov 2026 04:02:53 +0000
Message-ID: <582468.c6595132776@nixpkgs.nixlore.dev>
In-Reply-To: <582468@nixpkgs.nixlore.dev>
References: <582468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582468#issuecomment-6595132776
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582468`
Commit: [`2a319827e958854dd9599d346aa6ed2ae4703b38`](https://github.com/NixOS/nixpkgs/commit/2a319827e958854dd9599d346aa6ed2ae4703b38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a319827e958854dd9599d346aa6ed2ae4703b38..pull/582468/head))
Merge: [`1f7f0990249cab782727fc8db2c0936b2e12062a`](https://github.com/NixOS/nixpkgs/commit/1f7f0990249cab782727fc8db2c0936b2e12062a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575433058/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qkpfi8j07l46g0xzmihshv5nhd4zbb2x-plus42-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p0n452f9pm9lc5cxcgdx67lp2z8585n4-plus42-1.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plus42

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- plus42
