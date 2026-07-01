From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interval-tree: 3.1.1 -> 3.1.2
Date: Wed, 01 Jul 2026 22:34:25 +0000
Message-ID: <537574.c4860568621@nixpkgs.nixlore.dev>
In-Reply-To: <537574@nixpkgs.nixlore.dev>
References: <537574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537574#issuecomment-4860568621
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537574`
Commit: [`96f486ba9769a1fa6e0ec2a501b01684d8f81c36`](https://github.com/NixOS/nixpkgs/commit/96f486ba9769a1fa6e0ec2a501b01684d8f81c36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96f486ba9769a1fa6e0ec2a501b01684d8f81c36..pull/537574/head))
Merge: [`6ee8eac1f2753645cff32cb9593d3f95273d73bf`](https://github.com/NixOS/nixpkgs/commit/6ee8eac1f2753645cff32cb9593d3f95273d73bf)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28551934623/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/a580mdnjiw77s14r5229v84dbdwan3wi-interval-tree-3.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zbw85bw41rrpp6f2iwfdyi8jisdalkzn-interval-tree-3.1.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ix5qk295q9b1i1x4nii54xx06gg69n7n-interval-tree-3.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i0yw4dvxs7v43s0n27hfyr3fq21laz7s-interval-tree-3.1.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- interval-tree

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- interval-tree

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- interval-tree

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- interval-tree
