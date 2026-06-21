From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.4.7 -> 1.4.8
Date: Sun, 21 Jun 2026 13:58:04 +0000
Message-ID: <533919.c4762203075@nixpkgs.nixlore.dev>
In-Reply-To: <533919@nixpkgs.nixlore.dev>
References: <533919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533919#issuecomment-4762203075
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533919`
Commit: [`938781d596754158ee055fe373d0a98f52095fce`](https://github.com/NixOS/nixpkgs/commit/938781d596754158ee055fe373d0a98f52095fce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/938781d596754158ee055fe373d0a98f52095fce..pull/533919/head))
Merge: [`b4d616110ed6b535789f9f41ab8904ebaafb0e22`](https://github.com/NixOS/nixpkgs/commit/b4d616110ed6b535789f9f41ab8904ebaafb0e22)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27906058556/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8427b8i704pdk3l1sxv5yzv2dcb2h59z-rustdesk-1.4.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lb9dx95fcgsc5dryni3mr7xg6jrgpi0f-rustdesk-1.4.8
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rustdesk

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rustdesk

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
