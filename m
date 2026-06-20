From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji: 6.7.0 -> 6.8.0
Date: Sat, 20 Jun 2026 16:18:42 +0000
Message-ID: <533649.c4758971255@nixpkgs.nixlore.dev>
In-Reply-To: <533649@nixpkgs.nixlore.dev>
References: <533649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533649#issuecomment-4758971255
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533649`
Commit: [`acfef4b46a2a433c8e06de1286d66bd146c4d31f`](https://github.com/NixOS/nixpkgs/commit/acfef4b46a2a433c8e06de1286d66bd146c4d31f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/acfef4b46a2a433c8e06de1286d66bd146c4d31f..pull/533649/head))
Merge: [`ae11c822f4ad9d2f00cfe9d8fcfbd38f694606d7`](https://github.com/NixOS/nixpkgs/commit/ae11c822f4ad9d2f00cfe9d8fcfbd38f694606d7)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27876664021/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7aj1s6rp0phmsac1h3d7pxhjyg2qgrda-rofimoji-6.8.0-dist \
  /nix/store/whlzmc1r4fsf8hrpmj0wyx0nkkdad642-rofimoji-6.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dgmxn2w49vcdrp610y6inrdbbbfwnslh-rofimoji-6.8.0-dist \
  /nix/store/802niwzfh3wq4621xqawvjwzwcwv5jaa-rofimoji-6.8.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/96c8smjlf3jrpa2chair53n8730550w8-rofimoji-6.8.0-dist \
  /nix/store/c5brm7ijy76ax02zjm3dv0ilp0k3amhk-rofimoji-6.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/iagjqzksq9ki0pbhlwinxx5k07w4snvv-rofimoji-6.8.0-dist \
  /nix/store/jn7h6q7ai20i8rffxbfjx23vjfw1mc1w-rofimoji-6.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rofimoji

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rofimoji

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rofimoji

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rofimoji
