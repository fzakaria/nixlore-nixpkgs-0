From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.johnpapa.winteriscoming: 1.4.4 -> 1.5.0
Date: Sun, 26 Jul 2026 02:59:16 +0000
Message-ID: <545820.c5081716853@nixpkgs.nixlore.dev>
In-Reply-To: <545820@nixpkgs.nixlore.dev>
References: <545820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545820#issuecomment-5081716853
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545820`
Commit: [`4279a496261f40fb08d4518a554aca41e4198910`](https://github.com/NixOS/nixpkgs/commit/4279a496261f40fb08d4518a554aca41e4198910) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4279a496261f40fb08d4518a554aca41e4198910..pull/545820/head))
Merge: [`22694dfd39638f03c2e8278a0e84ee2db8057293`](https://github.com/NixOS/nixpkgs/commit/22694dfd39638f03c2e8278a0e84ee2db8057293)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/30185322895/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xd6l6xgpahaj8p0fidxmn7f37m3fzmx1-vscode-extension-johnpapa-winteriscoming-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y7r0kccx905smc9iv3dlw1inr36xixkg-vscode-extension-johnpapa-winteriscoming-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/33zx6rsn9b28k5kislpp2k1csd03x1bs-vscode-extension-johnpapa-winteriscoming-1.5.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.johnpapa.winteriscoming

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vscode-extensions.johnpapa.winteriscoming

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vscode-extensions.johnpapa.winteriscoming
