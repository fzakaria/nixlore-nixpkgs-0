From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-posh: 29.18.0 -> 29.19.0
Date: Sat, 27 Jun 2026 06:18:30 +0000
Message-ID: <535918.c4815586471@nixpkgs.nixlore.dev>
In-Reply-To: <535918@nixpkgs.nixlore.dev>
References: <535918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535918#issuecomment-4815586471
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535918`
Commit: [`ed033eb3a2fef68087c5208ad2fd7a3e89e3d712`](https://github.com/NixOS/nixpkgs/commit/ed033eb3a2fef68087c5208ad2fd7a3e89e3d712) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed033eb3a2fef68087c5208ad2fd7a3e89e3d712..pull/535918/head))
Merge: [`088765efb1529109329ced4512cd3e3994619a62`](https://github.com/NixOS/nixpkgs/commit/088765efb1529109329ced4512cd3e3994619a62)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28280786785/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3vxw0ws22jwmnh673r03kcvvkqvp7jyc-oh-my-posh-29.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hwn93l3q99bpdfmd4f0nmbr2qc4jg7rb-oh-my-posh-29.19.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9r6ayrga14wllcjxmb8slawh3qifw6k3-oh-my-posh-29.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y3rw6v4m8ylqxvi2ka7f9hi2k5wp7ip7-oh-my-posh-29.19.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- oh-my-posh

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- oh-my-posh

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- oh-my-posh

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- oh-my-posh
