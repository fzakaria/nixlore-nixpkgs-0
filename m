From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkus: 3.36.1 -> 3.36.3
Date: Mon, 15 Jun 2026 05:38:04 +0000
Message-ID: <531878.c4704889871@nixpkgs.nixlore.dev>
In-Reply-To: <531878@nixpkgs.nixlore.dev>
References: <531878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531878#issuecomment-4704889871
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531878`
Commit: [`5271c0b8cbfefd89f443dcaccf89bb85c5631380`](https://github.com/NixOS/nixpkgs/commit/5271c0b8cbfefd89f443dcaccf89bb85c5631380) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5271c0b8cbfefd89f443dcaccf89bb85c5631380..pull/531878/head))
Merge: [`382ee832606618da7b04c8860fa58eb6b5a1c88e`](https://github.com/NixOS/nixpkgs/commit/382ee832606618da7b04c8860fa58eb6b5a1c88e)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27526124942/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4ycwxbsbz99g23ixvh4sl8h06mx2g6ky-quarkus-cli-3.36.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0jq6s51n88frd9vw0vyfwy9n5rnv6asn-quarkus-cli-3.36.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4sd600bcbj5n5dqij80mlg74dagl76vk-quarkus-cli-3.36.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/z54qqbhn1mhxkqarwjismk75gdpnaihv-quarkus-cli-3.36.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- quarkus

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- quarkus

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- quarkus

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- quarkus
