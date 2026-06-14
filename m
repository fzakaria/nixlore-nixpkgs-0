From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haylxon: 1.1.0 -> 1.2.1
Date: Sun, 14 Jun 2026 04:46:25 +0000
Message-ID: <531494.c4700723405@nixpkgs.nixlore.dev>
In-Reply-To: <531494@nixpkgs.nixlore.dev>
References: <531494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531494#issuecomment-4700723405
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531494`
Commit: [`c450563ca59f04a7830b981c8baf4225e3134ab5`](https://github.com/NixOS/nixpkgs/commit/c450563ca59f04a7830b981c8baf4225e3134ab5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c450563ca59f04a7830b981c8baf4225e3134ab5..pull/531494/head))
Merge: [`b5ac7d4f2ca465a7e3051aa34e0316dda62bdf40`](https://github.com/NixOS/nixpkgs/commit/b5ac7d4f2ca465a7e3051aa34e0316dda62bdf40)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27488322448/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cqwbdxdx1b6cxa8ggl5kgkq9wa1jy0vv-haylxon-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/iw68iqigy1g3rmjk5bjcb4lh3dcmdf7k-haylxon-1.2.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kch8gg7mvhs83i5bf8fcq806prpb9qsq-haylxon-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cbclqmi37psp0fv4q3wjv6ccnngv1a7n-haylxon-1.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- haylxon

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- haylxon

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- haylxon

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- haylxon
