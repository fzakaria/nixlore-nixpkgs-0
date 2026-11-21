From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.yesoreyeram-infinity-datasource: 4.1.6 -> 4.1.8
Date: Sat, 21 Nov 2026 22:40:29 +0000
Message-ID: <591196.c7070346160@nixpkgs.nixlore.dev>
In-Reply-To: <591196@nixpkgs.nixlore.dev>
References: <591196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591196#issuecomment-7070346160
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591196`
Commit: [`873e9adcaa38e07c595ce87a96019a603abed65d`](https://github.com/NixOS/nixpkgs/commit/873e9adcaa38e07c595ce87a96019a603abed65d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/873e9adcaa38e07c595ce87a96019a603abed65d..pull/591196/head))
Merge: [`e4bc5239910cb42dd75e93409a081260b87eb75f`](https://github.com/NixOS/nixpkgs/commit/e4bc5239910cb42dd75e93409a081260b87eb75f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44957394756/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9zb8576wibd84l5xn07mls8267dz5k6g-yesoreyeram-infinity-datasource-4.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3y2mzmnshq3mm6aqbwlgwyp7dfrbc2lr-yesoreyeram-infinity-datasource-4.1.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wqmn3vs2901idpxgmk9n0xlbc6yk0kvq-yesoreyeram-infinity-datasource-4.1.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.yesoreyeram-infinity-datasource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.yesoreyeram-infinity-datasource

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.yesoreyeram-infinity-datasource
