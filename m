From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlpage: 0.44.0 -> 0.44.1
Date: Sun, 21 Jun 2026 06:00:50 +0000
Message-ID: <533808.c4761075506@nixpkgs.nixlore.dev>
In-Reply-To: <533808@nixpkgs.nixlore.dev>
References: <533808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533808#issuecomment-4761075506
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533808`
Commit: [`098ed9206036366fb77dd2204a2efc5a8f952408`](https://github.com/NixOS/nixpkgs/commit/098ed9206036366fb77dd2204a2efc5a8f952408) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/098ed9206036366fb77dd2204a2efc5a8f952408..pull/533808/head))
Merge: [`6d73d88c741c339d81f931d9b9b872a1a169447d`](https://github.com/NixOS/nixpkgs/commit/6d73d88c741c339d81f931d9b9b872a1a169447d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27894705051/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yfs2dsg57xy0r88rw4ia7vqi8sd09v11-sqlpage-0.44.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rk35y6vzwnc81vvmpjmwa9jbxl2fcsrh-sqlpage-0.44.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dwvnd3ligfqf4zmcmphh3g6ak2zviich-sqlpage-0.44.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xllh3jyy50m00wmg2nw2mb8vnphskbcz-sqlpage-0.44.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sqlpage

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sqlpage

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sqlpage

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sqlpage
