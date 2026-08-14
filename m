From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: 2.8.0 -> 2.8.1
Date: Fri, 14 Aug 2026 01:18:53 +0000
Message-ID: <552466.c5288299539@nixpkgs.nixlore.dev>
In-Reply-To: <552466@nixpkgs.nixlore.dev>
References: <552466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552466#issuecomment-5288299539
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552466`
Commit: [`876eae0c4a06634131a71542b23d4e5983a7f462`](https://github.com/NixOS/nixpkgs/commit/876eae0c4a06634131a71542b23d4e5983a7f462) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/876eae0c4a06634131a71542b23d4e5983a7f462..pull/552466/head))
Merge: [`4a5a118ed8e352d0cf10671219e2a27660d0a079`](https://github.com/NixOS/nixpkgs/commit/4a5a118ed8e352d0cf10671219e2a27660d0a079)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31758196121/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/91hcjzb4yf9w2mrf2zp2b3g1bd6d9r3d-spacetimedb-2.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cll0j5wzxarf3zxbjsrcl7z901bj1chx-spacetimedb-2.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/icbi2jqh9ddf22l27fhqa6h379x3dzl1-spacetimedb-2.8.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- spacetimedb

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- spacetimedb

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- spacetimedb
