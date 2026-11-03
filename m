From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd-jgrpp: 0.73.4 -> 0.73.5
Date: Tue, 03 Nov 2026 05:03:26 +0000
Message-ID: <582034.c6595902111@nixpkgs.nixlore.dev>
In-Reply-To: <582034@nixpkgs.nixlore.dev>
References: <582034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582034#issuecomment-6595902111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582034`
Commit: [`bacc52147ac4356998a6df3328a6ff77b91ab0ff`](https://github.com/NixOS/nixpkgs/commit/bacc52147ac4356998a6df3328a6ff77b91ab0ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bacc52147ac4356998a6df3328a6ff77b91ab0ff..pull/582034/head))
Merge: [`5cea1bd517ebb3da61b31edc8160a7e043a6993f`](https://github.com/NixOS/nixpkgs/commit/5cea1bd517ebb3da61b31edc8160a7e043a6993f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41580257227/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xfng1gf0npwdldll3r0s1phk7kn8ghcg-openttd-jgrpp-0.73.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g3yf3v81vwax746gw7bsm46my8ryd9mp-openttd-jgrpp-0.73.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openttd-jgrpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openttd-jgrpp
