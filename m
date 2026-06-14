From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot: 1.22.0 -> 1.23.2
Date: Sun, 14 Jun 2026 11:19:17 +0000
Message-ID: <531600.c4701581799@nixpkgs.nixlore.dev>
In-Reply-To: <531600@nixpkgs.nixlore.dev>
References: <531600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531600#issuecomment-4701581799
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531600`
Commit: [`29abfab5ed4d2766a91a474a08de860886eca2b2`](https://github.com/NixOS/nixpkgs/commit/29abfab5ed4d2766a91a474a08de860886eca2b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29abfab5ed4d2766a91a474a08de860886eca2b2..pull/531600/head))
Merge: [`8373e8adda34a8cc3deff6db9acd8ceb0a7822ea`](https://github.com/NixOS/nixpkgs/commit/8373e8adda34a8cc3deff6db9acd8ceb0a7822ea)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27496819226/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qp4hx27919dav1l1ffkkg79vhv2zsx4v-coroot-1.22.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5ln2d8kh2rrh90a9rxq5aqaczm8k0jlf-coroot-1.22.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lygax5syaldssfhw8d4dlns2imf8wms3-coroot-1.22.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i833bpj4bhn56dfha2nnfysz8mc3v0id-coroot-1.22.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- coroot

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- coroot

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- coroot

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- coroot
