From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textlint: 15.2.1 -> 15.7.1
Date: Sat, 27 Jun 2026 08:00:49 +0000
Message-ID: <535930.c4815983228@nixpkgs.nixlore.dev>
In-Reply-To: <535930@nixpkgs.nixlore.dev>
References: <535930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535930#issuecomment-4815983228
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535930`
Commit: [`062e157d63fa4596ef866ac6b34c4958d5de849c`](https://github.com/NixOS/nixpkgs/commit/062e157d63fa4596ef866ac6b34c4958d5de849c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/062e157d63fa4596ef866ac6b34c4958d5de849c..pull/535930/head))
Merge: [`61f5368acf4ea90581e79ccb66bd84ed944057d8`](https://github.com/NixOS/nixpkgs/commit/61f5368acf4ea90581e79ccb66bd84ed944057d8)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28282747043/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bqp04q4rpc07df2a51i8avv2b81ram6h-textlint-15.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bkp77yxfcyjy3pyp2fdz3nl4hh97hkgj-textlint-15.7.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fhwdfplh56yk03vwixq4ncls03jfpnzr-textlint-15.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fsbkabz4bsvv8dapca5mb0xzvh3xj2j1-textlint-15.7.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- textlint

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- textlint

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- textlint

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- textlint
