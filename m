From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worktrunk: 0.56.0 -> 0.58.0
Date: Sun, 14 Jun 2026 10:44:27 +0000
Message-ID: <531554.c4701500080@nixpkgs.nixlore.dev>
In-Reply-To: <531554@nixpkgs.nixlore.dev>
References: <531554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531554#issuecomment-4701500080
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531554`
Commit: [`1e68037f555f4f7c1dbe5f5bb36bc0ee9e3da451`](https://github.com/NixOS/nixpkgs/commit/1e68037f555f4f7c1dbe5f5bb36bc0ee9e3da451) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e68037f555f4f7c1dbe5f5bb36bc0ee9e3da451..pull/531554/head))
Merge: [`428d50be3ea0daf3e9af471bcdfb0ea2fc9a36cc`](https://github.com/NixOS/nixpkgs/commit/428d50be3ea0daf3e9af471bcdfb0ea2fc9a36cc)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27495781752/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/g4xz92kc26avbs0fk5s2yabkzg1dfp8j-worktrunk-0.58.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mkzifsxvja779wykg6m6lb67nal80jnb-worktrunk-0.58.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/isvjvpkdnwzqaf0r9gln9483v0khl1jr-worktrunk-0.58.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lci9k694akixj5z8pa7cwma4lmd9bqmf-worktrunk-0.58.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- worktrunk

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- worktrunk

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- worktrunk

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- worktrunk
