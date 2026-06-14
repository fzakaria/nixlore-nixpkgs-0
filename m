From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.auto-entities: 2.4.0 -> 2.4.1
Date: Sun, 14 Jun 2026 04:24:24 +0000
Message-ID: <531526.c4700681208@nixpkgs.nixlore.dev>
In-Reply-To: <531526@nixpkgs.nixlore.dev>
References: <531526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531526#issuecomment-4700681208
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531526`
Commit: [`e5ccf8ec3a0376aadb45ba975982c49551b2db07`](https://github.com/NixOS/nixpkgs/commit/e5ccf8ec3a0376aadb45ba975982c49551b2db07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5ccf8ec3a0376aadb45ba975982c49551b2db07..pull/531526/head))
Merge: [`7dd4a95459843077436e4263d3bc42803c2960d5`](https://github.com/NixOS/nixpkgs/commit/7dd4a95459843077436e4263d3bc42803c2960d5)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27488105745/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kiz34lncy4pn695qy1hgq47mbb2xkqgb-auto-entities-2.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/70khisv95yp8454y2kb8fs9b3yp1y1p6-auto-entities-2.4.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/j6cy127xxy5s5p22vjmmmmqsh4kq91y3-auto-entities-2.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/61q161vkhxv9047x55n0allxn4295i7b-auto-entities-2.4.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.auto-entities

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.auto-entities

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.auto-entities

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.auto-entities
