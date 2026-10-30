From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asahi-btsync: 0.2.5 -> 0.2.6
Date: Fri, 30 Oct 2026 16:50:37 +0000
Message-ID: <534990.c6528303855@nixpkgs.nixlore.dev>
In-Reply-To: <534990@nixpkgs.nixlore.dev>
References: <534990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534990#issuecomment-6528303855
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 534990 --eval local`
Commit: [`abf782860fd82a8e4f9093e6dca70a6b2c77eb1a`](https://github.com/NixOS/nixpkgs/commit/abf782860fd82a8e4f9093e6dca70a6b2c77eb1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/abf782860fd82a8e4f9093e6dca70a6b2c77eb1a..pull/534990/head))
Merge: [`ecf7bac21d3c97904d8be51933dc4ef0020361e7`](https://github.com/NixOS/nixpkgs/commit/ecf7bac21d3c97904d8be51933dc4ef0020361e7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41092119203/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/agk3r4v8c74jy2qhzm5qr2hds2c5xiqi-asahi-btsync-0.2.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3yrriva2685pqhcjxkl3k41p9l836yb1-asahi-btsync-0.2.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- asahi-btsync

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- asahi-btsync
