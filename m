From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.43 -> 2.44
Date: Mon, 22 Jun 2026 01:42:22 +0000
Message-ID: <534069.c4764016260@nixpkgs.nixlore.dev>
In-Reply-To: <534069@nixpkgs.nixlore.dev>
References: <534069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534069#issuecomment-4764016260
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534069`
Commit: [`0260bcb1f365ea4eada9a14c851094bc0641acef`](https://github.com/NixOS/nixpkgs/commit/0260bcb1f365ea4eada9a14c851094bc0641acef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0260bcb1f365ea4eada9a14c851094bc0641acef..pull/534069/head))
Merge: [`f1a4813e86b3eccf04c1eb70b7e181ca1f4fd1a5`](https://github.com/NixOS/nixpkgs/commit/f1a4813e86b3eccf04c1eb70b7e181ca1f4fd1a5)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27924016786/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0zg4pcwshsav347sgzbx7838ngaggl8x-newsboat-2.44
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8pfdjznkjpzs438p10srf3msq7pxhsjf-newsboat-2.44
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qiy0r1rii5y7sbnv5vfkjfpsk95i5nnq-newsboat-2.44
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/imzzawlf6mrjnf6m8szci93ld3hps8pl-newsboat-2.44
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- newsboat

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- newsboat

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- newsboat

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- newsboat
