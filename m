From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carapace-bridge: 1.5.3 -> 1.6.0
Date: Sun, 21 Jun 2026 05:11:19 +0000
Message-ID: <533816.c4760982766@nixpkgs.nixlore.dev>
In-Reply-To: <533816@nixpkgs.nixlore.dev>
References: <533816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533816#issuecomment-4760982766
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533816`
Commit: [`8b962258950c09280934d8b8be63516194f0d7a2`](https://github.com/NixOS/nixpkgs/commit/8b962258950c09280934d8b8be63516194f0d7a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b962258950c09280934d8b8be63516194f0d7a2..pull/533816/head))
Merge: [`b856d04b50ebdd2bdc9d6368f5392f55c85991bc`](https://github.com/NixOS/nixpkgs/commit/b856d04b50ebdd2bdc9d6368f5392f55c85991bc)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27894215078/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/05q12x8d9j66r4g43khkgin35fim9qkd-carapace-bridge-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7abfh4xz76yfyjcqsr8brpdy8k9ias0x-carapace-bridge-1.6.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/764sir7a5jfksqgw68axapfbgv6p3hs9-carapace-bridge-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7h9kh7v1jxm9gd1s5z5785ygk4qyhg04-carapace-bridge-1.6.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- carapace-bridge

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- carapace-bridge

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- carapace-bridge

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- carapace-bridge
