From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yggdrasil-ng: 0.1.6 -> 0.2.0
Date: Wed, 01 Jul 2026 23:06:34 +0000
Message-ID: <537609.c4860734171@nixpkgs.nixlore.dev>
In-Reply-To: <537609@nixpkgs.nixlore.dev>
References: <537609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537609#issuecomment-4860734171
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537609`
Commit: [`f1fd88161c06331c9e58eadf2089705b878ccb53`](https://github.com/NixOS/nixpkgs/commit/f1fd88161c06331c9e58eadf2089705b878ccb53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1fd88161c06331c9e58eadf2089705b878ccb53..pull/537609/head))
Merge: [`7813c94e07e2252f2940eeebe00e5ba9785eb4d4`](https://github.com/NixOS/nixpkgs/commit/7813c94e07e2252f2940eeebe00e5ba9785eb4d4)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28552874677/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0lgam9s54xbcvbgccwi3akkfdy9ncphc-yggdrasil-ng-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4bxc8fryvjpclvj2cr5v3pr562l9cb4j-yggdrasil-ng-0.2.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d24w0dy8n87rpzdizs3rglx7hrg6i3dl-yggdrasil-ng-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kbgmwxwqnd2ajgb20kfvbb05j722wpzi-yggdrasil-ng-0.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- yggdrasil-ng

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- yggdrasil-ng

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- yggdrasil-ng

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- yggdrasil-ng
