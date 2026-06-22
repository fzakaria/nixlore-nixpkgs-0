From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.haskell.haskell: 2.8.0 -> 2.8.1
Date: Mon, 22 Jun 2026 01:35:45 +0000
Message-ID: <534065.c4763995821@nixpkgs.nixlore.dev>
In-Reply-To: <534065@nixpkgs.nixlore.dev>
References: <534065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534065#issuecomment-4763995821
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534065`
Commit: [`c51d0ad4a8cb32955128256b01ac5649ef215c8c`](https://github.com/NixOS/nixpkgs/commit/c51d0ad4a8cb32955128256b01ac5649ef215c8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c51d0ad4a8cb32955128256b01ac5649ef215c8c..pull/534065/head))
Merge: [`a67582f37d006c39d562b5b3c1fb7bfa5c9c32b2`](https://github.com/NixOS/nixpkgs/commit/a67582f37d006c39d562b5b3c1fb7bfa5c9c32b2)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27924045690/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5jc300yng6j0y4j5lnjvpqlbs8kdk8a8-vscode-extension-haskell-haskell-2.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kmid7sq39qv8dkq84bdg3divg7ms6fy0-vscode-extension-haskell-haskell-2.8.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/j6vkhinqlcy52rf25y9a423fwqb4gcbr-vscode-extension-haskell-haskell-2.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/sjx0y07l8x0fyvzxxq967194fnb994pp-vscode-extension-haskell-haskell-2.8.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.haskell.haskell

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.haskell.haskell

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.haskell.haskell

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.haskell.haskell
