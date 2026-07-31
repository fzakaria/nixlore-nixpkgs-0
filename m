From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixieditor: 2.1.1.5->2.1.2.2
Date: Fri, 31 Jul 2026 08:41:54 +0000
Message-ID: <547665.c5141023714@nixpkgs.nixlore.dev>
In-Reply-To: <547665@nixpkgs.nixlore.dev>
References: <547665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547665#issuecomment-5141023714
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547665`
Commit: [`6401ee83138a4f4df466ab70bb41d8c0c7772f8b`](https://github.com/NixOS/nixpkgs/commit/6401ee83138a4f4df466ab70bb41d8c0c7772f8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6401ee83138a4f4df466ab70bb41d8c0c7772f8b..pull/547665/head))
Merge: [`02071d11eac007360640aeff84a53ae6a841043f`](https://github.com/NixOS/nixpkgs/commit/02071d11eac007360640aeff84a53ae6a841043f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/30616924582/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y50n7yw4gblk49bsgfq8bs7r36rs801b-pixieditor-2.1.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hjpzl4bnhjn9f8zki3ybx456lgdxgx11-pixieditor-2.1.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pixieditor

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pixieditor

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- pixieditor
