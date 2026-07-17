From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rufin: 0.8.0 -> 0.9.0
Date: Fri, 17 Jul 2026 22:30:34 +0000
Message-ID: <542721.c5008101993@nixpkgs.nixlore.dev>
In-Reply-To: <542721@nixpkgs.nixlore.dev>
References: <542721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542721#issuecomment-5008101993
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542721`
Commit: [`5b1b43076eee4720ea4f484c0a9d0d5f56713feb`](https://github.com/NixOS/nixpkgs/commit/5b1b43076eee4720ea4f484c0a9d0d5f56713feb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b1b43076eee4720ea4f484c0a9d0d5f56713feb..pull/542721/head))
Merge: [`c5b9e640955cf34e64e2308c26fe48eceed552b2`](https://github.com/NixOS/nixpkgs/commit/c5b9e640955cf34e64e2308c26fe48eceed552b2)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29617425475/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/c2lwhizk2bq6javn7nc29505wxnj0bfv-rufin-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ky88cc11c8ns22bqyccgcldqa0zalzs8-rufin-0.9.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rufin

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rufin

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
